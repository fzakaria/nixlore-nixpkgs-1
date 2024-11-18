From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: fix darwin build
Date: Mon, 18 Nov 2024 20:29:46 +0000
Message-ID: <356983.rc1847228471@nixpkgs.nixlore.dev>
In-Reply-To: <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev> <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983#discussion_r1847228471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -163,6 +164,20 @@ self = stdenv.mkDerivation {
> [...]
> +      prefix=${iconv}
> +
> +      Name: iconv
> +      Description: GNU iconv
> +      Version: ${lib.getVersion iconv}
> +      Libs: -liconv
> +      EOF
> +    '')

Surely there's a better way to fix this, but if this gets the job done, I'm not opposed.

I guess you could use `writeTextFile` here, but that's obviously not the problem.
