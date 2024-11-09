From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 18:05:01 +0000
Message-ID: <354543.rc1835480927@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835446892@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835446892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835480927
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerd-fonts/update.js b/pkgs/by-name/ne/nerd-fonts/update.js
> @@ -0,0 +1,72 @@
> [...]
> +            pname: pname,
> +            attrName: convertAttrName(pname),
> +            dirName: font.patchedName.replaceAll(/\s+/gu, ""),
> +            version: convertVersion(font.version, releaseInfo.published_at.split("T")[0]),
> +            longDescription: font.description,
> +            license: font.licenseId,
> +            url: url,
> +            sha256: sha256,

Urh... According to [SIL Open Font License](https://openfontlicense.org/):

> [If the font has RFNs you may need to change the font name (both internal name fields and anything a user might see) to avoid using any RFNs.
](https://openfontlicense.org/how-to-modify-ofl-fonts/)

> [If any RFNs are declared for a font, then Modified Version(s) of that font made by anyone other than the copyright holder cannot use those RFNs in the font name.](https://openfontlicense.org/ofl-reserved-font-names/)

So I think "for configuration files" might not be the intended usage of RFNs. And it might even be expected not to use these names at all except for copyright declarations.
