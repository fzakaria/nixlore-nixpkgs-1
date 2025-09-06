From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 08:16:49 +0000
Message-ID: <355189.rc2326637522@nixpkgs.nixlore.dev>
In-Reply-To: <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev> <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#discussion_r2326637522
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/auto-layer.py b/pkgs/build-support/docker/auto-layer.py
> @@ -0,0 +1,164 @@
> [...]
> +    The minimal set of paths that together cover all input paths with their
> +    closure. None of the result paths depend on each other.
> +    """
> +    paths = set(paths)
> +    paths_deps = set.union(*(dependencies(d, key=key) for d in paths))
> +    return paths - paths_deps
> +
> +graph_file = sys.argv[1]

Here to the end of the file: put these top-level statements into a `main` function and use `if __name__ == '__main__'` test at the end
