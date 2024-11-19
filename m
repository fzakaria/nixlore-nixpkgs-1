From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: fix darwin build
Date: Tue, 19 Nov 2024 00:51:34 +0000
Message-ID: <356983.rc1847491006@nixpkgs.nixlore.dev>
In-Reply-To: <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev> <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983#discussion_r1847491006
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -163,6 +164,20 @@ self = stdenv.mkDerivation {
> [...]
> +
> +      Name: iconv
> +      Description: GNU iconv
> +      Version: ${lib.getVersion iconv}
> +      Libs: -liconv
> +      EOF
> +    '')
> +    iconv

Are you sure you want this? This is the `iconv(1)` binary. `libiconv` is already provided by the base SDK.
