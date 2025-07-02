From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager-receiver: 2025.5.21 -> 2025.7.2
Date: Wed, 02 Jul 2025 19:15:22 +0000
Message-ID: <421872.rc2180804291@nixpkgs.nixlore.dev>
In-Reply-To: <421872.rc2180751899@nixpkgs.nixlore.dev>
References: <421872@nixpkgs.nixlore.dev> <421872.rc2180751899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421872#discussion_r2180804291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
> @@ -2,27 +2,35 @@
> [...]
>    buildGo124Module,
>    fetchFromGitHub,
> +  versionCheckHook,
>    nix-update-script,
>  }:
>  
> -buildGo124Module rec {
> +buildGo124Module (finalAttrs: {

> I think what is meant is, that upstream uses 1.24 to build itself, e.g. here: https://github.com/metio/matrix-alertmanager-receiver/blob/2025.7.2/Dockerfile

Oh ok!



> I don't think that's an argument, though - we should try to build with the default version in nixpkgs. If that's not possible, then we can stick with 1.24.

I agree.
