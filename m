From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: unroll recursive git retrieval
Date: Sun, 03 Nov 2024 21:50:49 +0000
Message-ID: <277789.rc1827074159@nixpkgs.nixlore.dev>
In-Reply-To: <277789.rc1825649341@nixpkgs.nixlore.dev>
References: <277789@nixpkgs.nixlore.dev> <277789.rc1825649341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277789#discussion_r1827074159
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -234,13 +236,685 @@ buildPythonPackage rec {
> [...]
> -    repo = "pytorch";
> -    rev = "refs/tags/v${version}";
> -    fetchSubmodules = true;
> -    hash = "sha256-z41VAN4l/6hyHsxNOnJORy5EQK93kSMkDHRVQrdxv7k=";
> -  };
> +  # the following expression has been generated using
> +  # https://codeberg.org/gm6k/git-unroll
> +  src =

Good point. I'm now also exposing an update script through `passthru.unroll-src`.
