From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 16:43:21 +0000
Message-ID: <354543.rc1835446892@nixpkgs.nixlore.dev>
In-Reply-To: <354543.r2425472897@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.r2425472897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835446892
X-GitHub-Login: doronbehar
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

Hmm maybe use the "Reserved Font Name" as an attribute name? That is the most important attribute of the fonts - as it is the one you'd be using in configuration files.
