From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 08:18:18 +0000
Message-ID: <355189.rc2326639866@nixpkgs.nixlore.dev>
In-Reply-To: <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev> <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#discussion_r2326639866
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/auto-layer.py b/pkgs/build-support/docker/auto-layer.py
> @@ -0,0 +1,164 @@
> [...]
> +    """
> +    paths = set(paths)
> +    paths_deps = set.union(*(dependencies(d, key=key) for d in paths))
> +    return paths - paths_deps
> +
> +graph_file = sys.argv[1]
> +ignore_file = sys.argv[2] if len(sys.argv) > 2 else "/dev/null"
> +layer_limit = int(sys.argv[3]) if len(sys.argv) > 3 else 100

This is clearer as `argparse` parser which also allows `--help` to work.
