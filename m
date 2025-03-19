From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 13:07:33 +0000
Message-ID: <362414.rc2003289267@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003289267
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +          ''
> +            sedVerbose compile.sh \
> +              -e "/bazel_build /a\  --cxxopt=-fno-aligned-allocation --host_cxxopt=-fno-aligned-allocation \\\\" \
> +          ''
> +        }
> +
> +        # Also build parser_deploy.jar with bootstrap bazel
> +        # TODO: Turn into a proper patch

I'd really appreciate this. Sed is great for very targeted fixes, but this wide-scale rework is better as a patch, or a separate derivation.
