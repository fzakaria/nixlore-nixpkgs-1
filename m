From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datasets: 3.2.0 -> 3.4.1
Date: Wed, 19 Mar 2025 23:36:12 +0000
Message-ID: <391372.rc2004477607@nixpkgs.nixlore.dev>
In-Reply-To: <391372.patch.a50eb58f287c@nixpkgs.nixlore.dev>
References: <391372@nixpkgs.nixlore.dev> <391372.patch.a50eb58f287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391372#discussion_r2004477607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
> @@ -21,24 +21,18 @@
> [...]
> 
> -  # remove pyarrow<14.0.1 vulnerability fix
> -  postPatch = ''
> -    substituteInPlace src/datasets/features/features.py \
> -      --replace "import pyarrow_hotfix" "#import pyarrow_hotfix"
> -  '';
> -
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
Use the python lingo and clean the <3.8 optional. We only have 3.9 and newer.
