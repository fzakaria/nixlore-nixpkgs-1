From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: 9.4 -> 9.7
Date: Mon, 05 Feb 2024 22:37:23 +0000
Message-ID: <272425.rc1479011821@nixpkgs.nixlore.dev>
In-Reply-To: <272425.patch.feb20da98fe5@nixpkgs.nixlore.dev>
References: <272425@nixpkgs.nixlore.dev> <272425.patch.feb20da98fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272425#discussion_r1479011821
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39314,12 +39314,10 @@ with pkgs;
> [...]
>      stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
>      python = python3;
> -    protobuf = protobuf_21;
> -    # or-tools builds with -std=c++20, so abseil-cpp must
> -    # also be built that way
> -    abseil-cpp = abseil-cpp_202206.override {
> +    protobuf = protobuf_23;
> +    abseil-cpp = abseil-cpp.override {

OR-Tools [requires a specific version of abseil-cpp](https://github.com/google/or-tools/blob/v9.7/Dependencies.txt#L2), and historically it almost always fails to build with versions newer than the specified one, so we should still pin this to `abseil-cpp_202301`.
