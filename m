From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 08:34:52 +0000
Message-ID: <264675.rc1378521380@nixpkgs.nixlore.dev>
In-Reply-To: <264675.rc1378313254@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.rc1378313254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378521380
X-GitHub-Login: Atemu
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

Unless this purely data processing library explicitly *doesn't* support a certain platform, platforms.all is accurate.

Platforms is about what *could* be supported, not what currently is supported by Nixpkgs packaging of a software.

There's no reason why i.e. `hello` couldn't work on i.e. `wasm64-wasi` for example but it probably doesn't work right now.

Restricting platforms should be done when a package is explicitly only meant for a specific platform such as macOS apps or things that have hard dependencies on Linux-specific libraries.
