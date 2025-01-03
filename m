From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cinnabar: disable version check
Date: Fri, 03 Jan 2025 16:09:44 +0000
Message-ID: <367438.rc1901940104@nixpkgs.nixlore.dev>
In-Reply-To: <367438.rc1896109293@nixpkgs.nixlore.dev>
References: <367438@nixpkgs.nixlore.dev> <367438.rc1896109293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367438#discussion_r1901940104
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cinnabar/default.nix b/pkgs/applications/version-management/git-cinnabar/default.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  postPatch = ''
> +    substituteInPlace Cargo.toml --replace-fail 'default = ["version-check"]' 'default = []'

Rebased and amended.
