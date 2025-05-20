From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 20 May 2025 20:22:25 +0000
Message-ID: <388463.rc2098804642@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143932@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2098804642
X-GitHub-Login: Jappie3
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

good point, thanks!
