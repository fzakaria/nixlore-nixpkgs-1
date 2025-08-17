From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: 2023.0.0 -> 2023.3.0
Date: Sun, 17 Aug 2025 10:36:35 +0000
Message-ID: <285536.rc2280824476@nixpkgs.nixlore.dev>
In-Reply-To: <285536.patch.4cfd9081e7e8@nixpkgs.nixlore.dev>
References: <285536@nixpkgs.nixlore.dev> <285536.patch.4cfd9081e7e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285536#discussion_r2280824476
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -100,30 +111,35 @@ stdenv.mkDerivation rec {
> [...]
> +    (cmakeBool "ENABLE_SAMPLES" false)
> +
> +    # features
> +    (cmakeBool "ENABLE_INTEL_CPU" true)
> +    (cmakeBool "ENABLE_INTEL_GNA" true)
> +    (cmakeBool "ENABLE_JS" false)
> +    (cmakeBool "ENABLE_LTO" true)
> +    (cmakeBool "ENABLE_ONEDNN_FOR_GPU" false)

Hi @mweinelt, is there are reason that you've had disabled this flag? I'm just working on improving `openvino` packaging even further and build passes with `ENABLE_ONEDNN_FOR_GPU=true`, seems like it is a important improvement? Please let me know if you can ;)
