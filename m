From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Fri, 16 Aug 2024 13:06:35 +0000
Message-ID: <334996.rc1719817104@nixpkgs.nixlore.dev>
In-Reply-To: <334996.patch.f2a4ee0a3e43@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.patch.f2a4ee0a3e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1719817104
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -51,17 +53,17 @@ let
>  in
>  buildPythonPackage {
>    pname = "tensorflow" + lib.optionalString cudaSupport "-gpu";
> -  inherit (packages) version;
> +  version = packages."${"version" + lib.optionalString (cudaSupport && cudaPackages.cudaFlags.isJetsonBuild) "_jetson"}";

Using `isJetsonBuild` in quite a few places, maybe it's ok to inherit it in a let in before the derivation
