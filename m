From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:54:09 +0000
Message-ID: <362414.rc2003262800@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003262800
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +  platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +
> +  inherit (stdenv.hostPlatform) isDarwin isAarch64;
> +
> +  system = if isDarwin then "darwin" else "linux";
> +
> +  # on aarch64 Darwin, `uname -m` returns "arm64"
> +  arch = with stdenv.hostPlatform; if isDarwin && isAarch64 then "arm64" else parsed.cpu.name;

```suggestion
  arch = if isDarwin && isAarch64 then "arm64" else stdenv.hostPlatform.parsed.cpu.name;
```

Let's avoid this `with`
