From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: 3.9.1 -> 3.11.1, poselib: init at 2.0.4
Date: Tue, 18 Mar 2025 18:11:41 +0000
Message-ID: <390412.rc2001699718@nixpkgs.nixlore.dev>
In-Reply-To: <390412.rc2001567010@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev> <390412.rc2001567010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412#discussion_r2001699718
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
>        substituteInPlace Makefile.osx --replace "x86_64" "arm64"
>      '';
>  
> +  NIX_LDFLAGS = "-headerpad_max_install_names";

It's in commit message. This is introduced by `autoSignDarwinBinariesHook` (attempts to rewrite dylib but fails because not enough space in header) and should be removed in https://github.com/NixOS/nixpkgs/pull/369766. If I get that PR in, this won't be needed.
