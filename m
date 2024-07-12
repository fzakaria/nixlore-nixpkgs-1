From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.1
Date: Fri, 12 Jul 2024 02:02:28 +0000
Message-ID: <319880.rc1675006335@nixpkgs.nixlore.dev>
In-Reply-To: <319880.patch.119389a9a67a@nixpkgs.nixlore.dev>
References: <319880@nixpkgs.nixlore.dev> <319880.patch.119389a9a67a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319880#discussion_r1675006335
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -102,6 +107,13 @@ effectiveStdenv.mkDerivation rec {
> [...]
>      ./0001-eigen-allow-dependency-injection.patch
> +    # Incorporate a patch that has landed upstream which exposes new
> +    # 'abseil-cpp' libraries & modifies the 're2' CMakeLists to fix a
> +    # configuration error that around missing 'gmock' exports.
> +    #
> +    # This can be dropped once 'onnxruntime' cuts a new release & we update.
> +    # https://github.com/microsoft/onnxruntime/commit/b522df0ae477e59f60acbe6c92c8a64eda96cace
> +    ./update-re2.patch

@mweinelt should this comment be updated? i assumed that `onnxruntime` would incorporate changes like this one into minor releases, but `1.18.1` didn't have this fix so i guess it won't land until `1.19.x`?
