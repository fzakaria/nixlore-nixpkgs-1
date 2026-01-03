From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sat, 03 Jan 2026 20:33:07 +0000
Message-ID: <415364.rc2659136215@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2654820828@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2654820828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2659136215
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy-openblas32/default.nix b/pkgs/development/python-modules/scipy-openblas32/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "scipy-openblas32";
> +  version = "0.3.30.359.2";
> +  format = "wheel";
> +
> +  # Since this is intended to be a binary distribution of openblas for python
> +  # it makes sense to use the prebuilt binaries. Building from source did not work "out-of-the-box".

How to do this:
1. `scipy` uses `blas` which defaults to `OpenBLAS`. You can get the path to the `blas` library using `${lib.getLib blas}/lib` inside of a string (see item 5 below)
2. In every package that uses `scipy-openblas32`, remove it from the dependencies and inputs. Add `pythonRemoveDeps = [ "scipy-openblas32" ];`
3. Look through https://github.com/search?q=org%3APennyLaneAI%20OPENBLAS&type=code to see the different flags for supplying OpenBLAS.  
4. For example, `pennylane-lighting` passes `SCIPY_OPENBLAS` to `cmake`, see https://github.com/PennyLaneAI/pennylane-lightning/blob/d737348cbee7b28625e1cb98944503aec8e16fd7/Makefile#L78 
5. So, for `pennylane-lighting`, you can add `cmakeFlags = [ "-DSCIPY_OPENBLAS=${lib.getLib blas}/lib" ];`
6. Repeat as needed for the rest of the packages.
