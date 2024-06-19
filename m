From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 16:07:30 +0000
Message-ID: <320999.rc1646470435@nixpkgs.nixlore.dev>
In-Reply-To: <320999.rc1646448832@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev> <320999.rc1646448832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#discussion_r1646470435
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
> @@ -12,29 +12,24 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "libimobiledevice";
> -  version = "1.3.0+date=2023-04-30";
> +  version = "1.3.0-unstable-2024-05-20";
>  
>    outputs = [ "out" "dev" ];
>  
> +  passthru.updateScript = unstableGitUpdater { };

> `passthru` should be added just before `meta`
> I'd add `output` just before `passhtru`

so the `meta`, `outputs` and `passthru` are all in a phase after `configurePhase` ?
