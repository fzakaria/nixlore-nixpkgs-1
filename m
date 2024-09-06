From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Fri, 06 Sep 2024 08:49:19 +0000
Message-ID: <339393.c2333562058@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2333562058
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding it elsewhere requires to maintain a lot of duplicated code sprinkled everywhere: there are at least 5 NixOS modules for IPsec, each needs two rules for iptables and nftables and a switch to toggle them, it's just too much.

Maybe there could be a common configuration option, that is disabled by default, that all 5 of these modules enable that then add a common definition to add the rules to *networking.firewall.extraReversePathFilterRules* and *networking.nftables.preCheckRuleset*.

`services.networking.ipsec.enableReversePathFilterRules = true;`

```
config = mkIf enableReversePathFilterRules {
  networking.firewall.extraReversePathFilterRules = ''
    ...
  '';
  networking.nftables.preCheckRuleset = ''
    sed ...
  '';
}
```

iptables wise, I think the best way would be to add a rule to the *nixos-fw-rpfilter* chain in the *mangle* table to jump to a chain for user-defined reverse-path rules *nixos-fw-rpfilter-user* which could *ACCEPT* the traffic (as *RETURN* would just send it to be dropped).  The rules, eg `iptables -t mangle -A nixos-fw-rpfilter-user ... -j ACCEPT`, could then be added with *networking.firewall.extraCommands* in the same way as the above nftables ones.

If *ACCEPT* isn't okay, then it's possible to get fancy with a couple *MARK* rules, but it wouldn't actually make it any better other than letting it RETURN from the parent chain which would implicitly turn into an ACCEPT.

> Also that would not cover other software that doesn't have a module.

They could toggle said common option as well.

> If the firewall fails to load you will see a failed service and the system will show up as degraded in systemctl status. It's hard to not notice.

It actually is very easy to not notice, and there are multiple ways in which to have this fail with no error message until **AFTER** the firewall fails open, potentially exposing private services, the intranet, breaking remote access (and thus rollback methods).  If it's a server, there is a very real possibility someone would not notice before a database they were running was scraped by some automated crawler.

I don't see how downplaying the potential impact of the failure is constructive to attempting to find a solution to adding the IPsec rules required to stop the reverse-path filtering from dropping them.  Lets focus the issue at hand, adding the IPsec rules in a way that is safe.


> Yes, and I think they're both equally unsupported. If you build a custom kernel it's on you to not break enough NixOS modules for you setup to work.

Supported or unsupported is nuanced, however I'd appreciate it if you'd stop attempting to throw anything that doesn't fit the model of x86_64 and an all-module kernel as "unsupported" and any issue stemming from such as invalid.  I have built with common_config on a tier-2 platform, it should be supported, and I'm not the only user that does this.  Further, if the hardware was tier-1 this issue still would have presented itself.


> The only sure way is to try load the module at runtime and if it succeed run the command to insert the rule.

I've mentioned this multiple times.  There is not a kernel module to load that will tell you if there is support for that rule or not in nftables.
