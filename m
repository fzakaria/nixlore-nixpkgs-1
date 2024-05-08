From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 17:49:01 +0000
Message-ID: <310138.rc1594415837@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1594250419@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1594250419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594415837
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildInputs = [ libgcc stdenv.cc.cc.lib udev ];
> +
> +  dontBuild = true;
> +
> +  outputs = [ "out" "dev" ];
> +
> +  installPhase = ''
> +    runHook preInstall

`extraInstallCommands` doesn't seem to be a thing for `stdenv`. I think it's specific to fhsenv wrappers.
