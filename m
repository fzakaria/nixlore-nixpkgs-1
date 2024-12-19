From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:42:58 +0000
Message-ID: <354137.rc1891464725@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.3495b2eeff49@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.3495b2eeff49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891464725
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -474,6 +474,7 @@ stdenvNoCC.mkDerivation {
>          echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
>          echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib64" >> $out
>          echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib32" >> $out
> +        echo addToSearchPath "LINK_DLL_FOLDERS" "${libc_bin}/bin" > $out

It's a bit surprising that it's in bin — is that definitely right?
