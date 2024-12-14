From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkradiant: init at 3.9.0
Date: Sat, 14 Dec 2024 22:27:08 +0000
Message-ID: <358833.rc1885409492@nixpkgs.nixlore.dev>
In-Reply-To: <358833.patch.8999c8edd855@nixpkgs.nixlore.dev>
References: <358833@nixpkgs.nixlore.dev> <358833.patch.8999c8edd855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358833#discussion_r1885409492
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkradiant/package.nix b/pkgs/by-name/da/darkradiant/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      apple-sdk_11
> +    ];
> +
> +  # Tests source files are using an undefined reference to the openGL library
> +  doCheck = false;

```suggestion
  doCheck = true;
```
Works for me
