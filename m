From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: fix `optional-dependencies.all` eval
Date: Sun, 20 Apr 2025 09:43:27 +0000
Message-ID: <399997.rc2051682536@nixpkgs.nixlore.dev>
In-Reply-To: <399997.rc2051675195@nixpkgs.nixlore.dev>
References: <399997@nixpkgs.nixlore.dev> <399997.rc2051675195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399997#discussion_r2051682536
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
> @@ -139,10 +139,22 @@ buildPythonPackage rec {
> [...]
> -  optional-dependencies = rec {
> -    adag = cgraph;
> -    air = lib.unique (data ++ serve ++ tune ++ train);
> -    all = lib.flatten (builtins.attrValues optional-dependencies);
> +  optional-dependencies = lib.fix (self: {
> +    adag = self.cgraph;
> +    air = lib.unique (self.data ++ self.serve ++ self.tune ++ self.train);
> +    all = lib.flatten [

No preference here. Switched to `++`.
