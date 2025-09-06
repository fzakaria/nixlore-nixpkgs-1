From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 08:20:02 +0000
Message-ID: <355189.rc2326642155@nixpkgs.nixlore.dev>
In-Reply-To: <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev> <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#discussion_r2326642155
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/auto-layer.py b/pkgs/build-support/docker/auto-layer.py
> @@ -0,0 +1,164 @@
> [...]
> +    for ref in nodes[user]["references"]:
> +        nodes[ref]["users"] |= {user}
> +
> +def node_deps(path):
> +    return nodes[path]["references"]
> +
> +def node_users(path):
> +    return nodes[path]["users"]

I really dislike this mixing of globals and functions; it's quite hard to read, though it is quite terse. I'd rather pass through `nodes` or have an object that has methods on it than this style.

This is not a blocking comment.
