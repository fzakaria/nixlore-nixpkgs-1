From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 17 May 2025 14:59:41 +0000
Message-ID: <388463.rc2094143932@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2094143932
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +95,70 @@ let
> [...]
> +          else
> +            (elemAt nSplit 0);
> +        sectionName =
> +          # section.name, part after space in $n, or unnamed
> +          if (hasAttr "section" v) && (hasAttr "name" v.section) then
> +            v.section.name
> +          else
> +            (if (length nSplit == 2) then (elemAt nSplit 1) else "");

~~The should be computed as part of the option definition, not here, so they can be accessed from the configuration. i.e. something like~~

```
{config, ...}: {
  services.dovecot2.settings."foo bar" = {};
  assertions = [{assertion = config.services.dovecot2.settings."foo bar".section.type == "foo"; message = "...";}];
}
```

edit: yeah no forget about this, unless you find another way to solve it. the recursive definition doesn't work, see above
