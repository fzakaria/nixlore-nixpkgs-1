From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 17 May 2025 16:02:32 +0000
Message-ID: <388463.rc2094155865@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143932@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2094155865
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

But do at least use the splitting code that only splits once, I think what you have right now silently swallows the rest of the string. Not sure if that's intentional. Also not sure if dovecot allows spaces in the section name, but I think it's better to write it to the config explicitly instead of ignoring it.

```suggestion
        # Use the first component of the attr name as the section type, and the
        # rest if present as the section name
        splits = lib.elemAt (lib.elemAt (lib.split "^([^ ]+)( +(.+))?$" n) 1);
        sectionType =
          if v ? section && v.section ? type
          then v.section.type
          else splits 0;
        sectionName =
          if v ? section && v.section ? name
          then v.section.name
          else splits 2;
```
