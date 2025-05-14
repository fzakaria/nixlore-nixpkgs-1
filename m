From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/application/graphics: use callPackage
Date: Wed, 14 May 2025 18:27:10 +0000
Message-ID: <406042.rc2089509735@nixpkgs.nixlore.dev>
In-Reply-To: <406042.patch.702e8e6fc7c4@nixpkgs.nixlore.dev>
References: <406042@nixpkgs.nixlore.dev> <406042.patch.702e8e6fc7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406042#discussion_r2089509735
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -48,10 +46,11 @@ mkDerivation rec {
>    };
>  
>    buildInputs = [
> +    libsForQt5.wrapQtAppsHook

Please put this as the last item of nativeBuildInputs instead of putting it in buildInputs.
This should avoid a rebuild and be more correct.
