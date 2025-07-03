From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-metal: init at 0.59.1
Date: Thu, 03 Jul 2025 15:40:45 +0000
Message-ID: <421169.rc2183122241@nixpkgs.nixlore.dev>
In-Reply-To: <421169.rc2183079246@nixpkgs.nixlore.dev>
References: <421169@nixpkgs.nixlore.dev> <421169.rc2183079246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421169#discussion_r2183122241
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/include
> +    cp -r ../build/_deps/tt-logger-src/include/tt-logger $out/include/tt-logger
> +  '';
> +
> +  postInstall = ''

The pkg-config directory includes things defined in `pkgs/by-name/tt/tt-metal/deps.nix`, not tt-metal itself. A lot of those dependencies are already built in nixpkgs and they're just vendored to be patched for tt-metal. Also, the pkg-config files have bad include directory paths. Just removing it was simpler.
