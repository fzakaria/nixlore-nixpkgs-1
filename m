From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inotify: drop nose dependency; modernize
Date: Fri, 11 Oct 2024 19:31:26 +0000
Message-ID: <330776.rc1797352274@nixpkgs.nixlore.dev>
In-Reply-To: <330776.rc1727123691@nixpkgs.nixlore.dev>
References: <330776@nixpkgs.nixlore.dev> <330776.rc1727123691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330776#discussion_r1797352274
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
> @@ -2,31 +2,41 @@
> [...]
> -  nativeCheckInputs = [ nose ];
> +  postPatch = ''
> +    # First is needed because assertEquals was removed in python 3.12
> +    # Second and third are needed because these are the opposite pair now for some reason
> +    substituteInPlace tests/test_inotify.py \
> +      --replace-fail "assertEquals" "assertEqual" \
> +      --replace-fail "['IN_ISDIR', 'IN_CREATE']" "['IN_CREATE', 'IN_ISDIR']" \
> +      --replace-fail "['IN_ISDIR', 'IN_DELETE']" "['IN_DELETE', 'IN_ISDIR']"

No worries, I’ve been on and off with this stuff myself.

Result of `nixpkgs-review pr 330776` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- lxd-image-server
- lxd-image-server.dist
- pyrosimple
- pyrosimple.dist
- python311Packages.inotify
- python311Packages.inotify.dist
- python312Packages.inotify
- python312Packages.inotify.dist

LGTM; could you add a comment explaining why the tests are disabled?
