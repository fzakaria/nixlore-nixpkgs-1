From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: provide hashes for all 7.x releases.
Date: Mon, 31 Mar 2025 19:31:53 +0000
Message-ID: <394966.rc2021654709@nixpkgs.nixlore.dev>
In-Reply-To: <394966.rc2021644256@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev> <394966.rc2021644256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966#discussion_r2021654709
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -52,7 +52,22 @@ let
> [...]
> +    hash =
> +      {
> +        # Hashes of all non-release candidate public releases of bazel 7
> +        # as some projects like to pin/use a very particular version; this
> +        # makes them easily accessible with an option override.
> +        #
> +        # With the availability of a range of versions, maybe we can even use
> +        # that for a nix-backed `baselisk` functionality ?

Ideally bazelisk actually uses nix binaries, not some other sideloaded binaries (and as a NixOS user, I'd like to stay away from FHS as much as possible). Anyway, this comment was mostly as a potential teaser for someone who might be interested in that.
