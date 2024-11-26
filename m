From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopass-jsonapi: 1.15.14 -> 1.15.15
Date: Tue, 26 Nov 2024 12:21:08 +0000
Message-ID: <358760.rc1858442611@nixpkgs.nixlore.dev>
In-Reply-To: <358760.rc1858118426@nixpkgs.nixlore.dev>
References: <358760@nixpkgs.nixlore.dev> <358760.rc1858118426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358760#discussion_r1858442611
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # For ScreenCaptureKit.h
> +    apple-sdk_15

`apple-sdk_*` determines what APIs are available, `darwinMinVersionHook` determines what is required at runtime. Some applications will use available APIs without conditioning on runtime availability and some (like this Go code) will only use APIs if they are available on the minimum version rather than checking for runtime availability, so we have both knobs. Usually you don’t want to adjust the `darwinMinVersionHook` unless you have to. See [the docs](https://nixos.org/manual/nixpkgs/unstable/#sec-darwin) and [my longer‐form explanation](https://github.com/NixOS/nixpkgs/pull/352620#issuecomment-2452506995) if you want the algorithm I use for tricky cases (but in most cases you can follow the docs’ recommendation of “only do anything if the build breaks; if it does then use the lowest SDK that works; don’t do anything else”).
