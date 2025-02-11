From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sparse: cleanup & mark as broken on aarch64-linux
Date: Tue, 11 Feb 2025 20:48:01 +0000
Message-ID: <381086.rc1951580256@nixpkgs.nixlore.dev>
In-Reply-To: <381086.rc1951577977@nixpkgs.nixlore.dev>
References: <381086@nixpkgs.nixlore.dev> <381086.rc1951577977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381086#discussion_r1951580256
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparse/default.nix b/pkgs/development/python-modules/sparse/default.nix
> @@ -42,22 +43,23 @@ buildPythonPackage rec {
> [...]
>      downloadPage = "https://github.com/pydata/sparse/releases/tag/${version}";
> -    license = licenses.bsd3;
> -    maintainers = [ ];
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    badPlatforms = [
> +      # Most tests fail with: Fatal Python error: Segmentation fault
> +      # numba/typed/typedlist.py", line 344 in append

Maybe... Unfortunately, I lack the bandwidth to tackle this issue right now.
I think it is better to mark it as broken for now, and probably open an issue if necessary.
