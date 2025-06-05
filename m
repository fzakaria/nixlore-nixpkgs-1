From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Thu, 05 Jun 2025 19:18:04 +0000
Message-ID: <412880.rc2129954535@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2129954535
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    homepage = "https://crowdsec.net/";
> +    changelog = "https://github.com/crowdsecurity/${src.repo}/releases/tag/v${version}";
> +    description = "Crowdsec bouncer written in golang for firewalls";
> +    longDescription = ''
> +      CrowdSec Remediation Component written in golang for firewalls.
> +
> +      crowdsec-firewall-bouncer will fetch new and old decisions from a CrowdSec API and add them to a blocklist used by supported firewalls.
> +    '';

Trivial and unimportant nitpick / potentially preference, but style-wise this stands out to me; most of the existing `longDescription`s in Nixpkgs are hard-wrapped at 80 columns.
```suggestion
    longDescription = ''
      CrowdSec Remediation Component written in golang for firewalls.

      crowdsec-firewall-bouncer will fetch new and old decisions from a
      CrowdSec API and add them to a blocklist used by supported firewalls.
    '';
```

I'm not sure if including the 'supported firewalls' list from the README would be helpful or not.
```
      Supported firewalls:
      - iptables
      - nftables
      - ipset only
      - pf
```
