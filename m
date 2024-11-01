From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: unroll recursive git retrieval
Date: Fri, 01 Nov 2024 09:54:22 +0000
Message-ID: <277789.rc1825649341@nixpkgs.nixlore.dev>
In-Reply-To: <277789.patch.c243f041aa2b@nixpkgs.nixlore.dev>
References: <277789@nixpkgs.nixlore.dev> <277789.patch.c243f041aa2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277789#discussion_r1825649341
X-GitHub-Login: FliegendeWurst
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

Given the size of this expression, I think it would be best to outsource it to a new file `src.nix` or similar.
