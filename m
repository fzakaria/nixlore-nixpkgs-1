From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Mon, 22 Apr 2024 13:49:17 +0000
Message-ID: <305300.rc1574791762@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573554717@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573554717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1574791762
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +let
> +  version = "1.1.2";
> +  torch = python3.pkgs.torch.override { inherit cudaSupport; };
> +  # Using a normal stdenv with cuda torch gives
> +  # ld: /nix/store/k1l7y96gv0nc685cg7i3g43i4icmddzk-python3.11-torch-2.2.1-lib/lib/libc10.so: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
> +  mkDerivation = (if cudaSupport then gcc12Stdenv else stdenv).mkDerivation;
> +in
> +mkDerivation {

Ah, I see. It would look [like this](https://github.com/jcaesar/fork2pr-nixpkgs/commit/781cf99ef65ea01560ede366dd84054668e3bb20), I guess. That's neat in a lot of situations, but I'm not sure it makes sense here: if somebody decides to use `environment.systemPackages = [ (opensplat.override { cudaSupport = true; }) ];` they'll get a build failure.
