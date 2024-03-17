From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Sun, 17 Mar 2024 15:10:49 +0000
Message-ID: <287609.rc1527532387@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1527500999@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1527500999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1527532387
X-GitHub-Login: reckenrode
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

I wasn’t sure either. I copied it from cc-wrapper. I can drop it.
