From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 14 Oct 2024 21:59:31 +0000
Message-ID: <328247.rc1800176952@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1800176952
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -241,25 +241,31 @@ buildPythonPackage {
> [...]
> -
> -      nativeCheckInputs = [ pytestCheckHook ];
> -      dontBuild = true;
> -      doCheck = true;
> -      requiredSystemFeatures = [ "cuda" ];
> -      installPhase = "touch $out";
> -    };
> +  passthru.gpuCheck = stdenv.mkDerivation {

Note: this is left outside `passthru.tests` on purpose, because of https://github.com/NixOS/ofborg/issues/678
