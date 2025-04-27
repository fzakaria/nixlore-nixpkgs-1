From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: 2.3.0 -> 2.4.0
Date: Sun, 27 Apr 2025 12:30:25 +0000
Message-ID: <401279.rc2062615844@nixpkgs.nixlore.dev>
In-Reply-To: <401279.rc2062613603@nixpkgs.nixlore.dev>
References: <401279@nixpkgs.nixlore.dev> <401279.rc2062613603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401279#discussion_r2062615844
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
> @@ -7,22 +7,34 @@
> [...]
> +      "shared"
> +    ]
> +    ++ (lib.optional (stdenv.isDarwin) [
> +      "shared_osx"
> +    ]);
> +
> +  postInstall = ''
> +    chmod +x $out/lib/libdiscord.so

I don't think there will even be a .so file on darwin - because it produces a .dylib as you say.

The line would fail on "file not found" or so.

I'd say, just remove the whole `postInstall` - I don't think we need it at all.
