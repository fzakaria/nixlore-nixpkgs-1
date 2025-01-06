From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keyscope: 1.3.0 -> 1.4.0
Date: Mon, 06 Jan 2025 03:10:35 +0000
Message-ID: <371261.rc1903606967@nixpkgs.nixlore.dev>
In-Reply-To: <371261.patch.af7ff9f279aa@nixpkgs.nixlore.dev>
References: <371261@nixpkgs.nixlore.dev> <371261.patch.af7ff9f279aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371261#discussion_r1903606967
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keyscope/default.nix b/pkgs/tools/security/keyscope/default.nix
> @@ -42,12 +42,15 @@ rustPlatform.buildRustPackage rec {
>  
>    VERGEN_GIT_SEMVER = "v${version}";
>  
> +  # Test require network access
> +  doCheck = false;
> +

`passthru.updateScript = nix-update-script {}`
