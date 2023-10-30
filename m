From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: check in patch for PyTorch PR 108847
Date: Mon, 30 Oct 2023 15:32:38 +0000
Message-ID: <264379.rc1376421143@nixpkgs.nixlore.dev>
In-Reply-To: <264379.rc1376414221@nixpkgs.nixlore.dev>
References: <264379@nixpkgs.nixlore.dev> <264379.rc1376414221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264379#discussion_r1376421143
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -143,12 +143,10 @@ in buildPythonPackage rec {
>      # base is 10.12. Until we upgrade, we can fall back on the older
>      # pthread support.
>      ./pthreadpool-disable-gcd.diff
> -  ] ++ lib.optionals stdenv.isLinux [
> +  ] ++ lib.optionals (stdenv.isLinux && (cudaSupport || rocmSupport)) [

Fixed in force-push. Will update the PR description.
