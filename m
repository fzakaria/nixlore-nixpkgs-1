From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 01:43:33 +0000
Message-ID: <264675.rc1378313254@nixpkgs.nixlore.dev>
In-Reply-To: <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378313254
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaribcaption/package.nix b/pkgs/by-name/li/libaribcaption/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Portable ARIB STD-B24 Caption Decoder/Renderer";
> +    homepage = "https://github.com/xqq/libaribcaption";
> +    changelog = "https://github.com/xqq/libaribcaption/releases/tag/${src.rev}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ chayleaf ];
> +    platforms = platforms.all;

I don't think this is accurate. `platforms.all` would include specialized build targets like `javascript-ghcjs` and `wasm64-wasi`

https://github.com/NixOS/nixpkgs/blob/0ac7840a74c53b62f124e86fcde8cdd45f2bc131/lib/systems/doubles.nix#L8-L59
