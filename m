From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Thu, 03 Jul 2025 13:49:06 +0000
Message-ID: <420296.rc2182848880@nixpkgs.nixlore.dev>
In-Reply-To: <420296.rc2182835282@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev> <420296.rc2182835282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#discussion_r2182848880
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
> @@ -2,61 +2,57 @@
> [...]
>  
>    patches = [
> -    # the upstream package only uses poetry for dependency management, not for package definition
> -    # this patch makes the package installable via poetry-core
> -    (replaceVars ./make-installable.patch {
> -      inherit version;
> -    })
> +    # this patch makes the package installable via hatchling

Upstream uses `pyinstaller` which is incompatible with nixpkgs.
https://github.com/VOICEVOX/voicevox_engine/blob/master/run.spec

I'm not sure they would want to have two different ways of installing stuff.
