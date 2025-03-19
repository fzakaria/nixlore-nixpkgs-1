From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:58:33 +0000
Message-ID: <362414.rc2003270611@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003270611
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +      # override this path to a builtin one
> +      (substituteAll {
> +        src = ./bazel_rc.patch;
> +        bazelSystemBazelRCPath = bazelRC;
> +      })
> +    ]
> +    # https://github.com/bazelbuild/bazel/issues/25124
> +    ++ lib.optional stdenv.hostPlatform.isDarwin (fetchpatch {

The other Darwin patches aren't conditional. Does this one need to be?
