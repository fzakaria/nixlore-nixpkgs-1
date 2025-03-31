From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: provide hashes for all 7.x releases.
Date: Mon, 31 Mar 2025 19:30:16 +0000
Message-ID: <394966.rc2021652835@nixpkgs.nixlore.dev>
In-Reply-To: <394966.rc2021642438@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev> <394966.rc2021642438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966#discussion_r2021652835
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -52,7 +52,22 @@ let
> [...]
>    src = fetchurl {
>      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
> -    hash = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";
> +    hash =
> +      {
> +        # Hashes of all non-release candidate public releases of bazel 7
> +        # as some projects like to pin/use a very particular version; this
> +        # makes them easily accessible with an option override.

The intent user-friendliness, that someone using bazel, they can simply get the correct version by using

```
  mybazel = pkgs.bazel_7.override {
    version = "7.5.0";
  };
```

This makes it user-friendly and alleviates the user to figure out URL and hash.

It is common enough to use specific versions of bazel that it would be a painful burden to users to further dig into the ways to get them.
