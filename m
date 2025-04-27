From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: 2.3.0 -> 2.4.0
Date: Sun, 27 Apr 2025 12:05:06 +0000
Message-ID: <401279.rc2062609824@nixpkgs.nixlore.dev>
In-Reply-To: <401279.patch.66aab274b46b@nixpkgs.nixlore.dev>
References: <401279@nixpkgs.nixlore.dev> <401279.patch.66aab274b46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401279#discussion_r2062609824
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

Why does this file need to be executable?

I think this might deserve a comment.
