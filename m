From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Wed, 06 Nov 2024 21:38:52 +0000
Message-ID: <338264.rc1831743265@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1817917603@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1817917603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1831743265
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +101,161 @@ let
> [...]
> +        if stdenv.hostPlatform.system == "x86_64-linux" then
> +          "sha256-II5R2YjaIejcO4Topdcz1H268eplYsYrW2oLJHKEkYw="
> +        else if stdenv.hostPlatform.system == "aarch64-linux" then
> +          "sha256-n8RMKf8OxJsEkcxLe7xZgMu9RyeU58NESFF9F0nLNC4="
> +        else if stdenv.hostPlatform.system == "aarch64-darwin" then
> +          "sha256-E6j31Sl+aGs6+Xdx+c0Xi6ryfYZ/ms5/HzIyc3QpMHY="
> +        else
> +          # x86_64-darwin

Ah I understand, you're right, I can make that change.
