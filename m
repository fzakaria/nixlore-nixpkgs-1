From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Sun, 17 Mar 2024 12:52:53 +0000
Message-ID: <287609.rc1527500999@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.39a5f4a6eea9@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.39a5f4a6eea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1527500999
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix b/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix
> @@ -0,0 +1,66 @@
> [...]
> + ln -s "$sdk" "$sdk/usr"
> +
> + install -D '${../../../build-support/setup-hooks/role.bash}' "$out/nix-support/setup-hook"
> + cat >> "$out/nix-support/setup-hook" <<-hook
> + #
> + # See comments in cc-wrapper's setup hook. This works exactly the same way.
> + #
> + # TODO(@Ericson2314): No native exception

Not sure we should attribute a TODO to someone else. I guess we can ask?
