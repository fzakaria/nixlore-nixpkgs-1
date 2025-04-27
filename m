From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: 2.3.0 -> 2.4.0
Date: Sun, 27 Apr 2025 12:20:15 +0000
Message-ID: <401279.rc2062613101@nixpkgs.nixlore.dev>
In-Reply-To: <401279.rc2062609824@nixpkgs.nixlore.dev>
References: <401279@nixpkgs.nixlore.dev> <401279.rc2062609824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401279#discussion_r2062613101
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
> @@ -16,13 +16,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "shared"
> +    ]
> +    ++ (lib.optional (stdenv.isDarwin) [
> +      "shared_osx"
> +    ]);
> +
> +  postInstall = ''
> +    chmod +x $out/lib/libdiscord.so

IIUC, at least on Linux, .so files don't *need* to be executable. So I wonder whether you hit an error somewhere without - or whether you just saw this as unusual.

Random reference: https://unix.stackexchange.com/a/61650
