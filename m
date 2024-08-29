From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: add linux support, 0.56.1 -> 0.56.2
Date: Thu, 29 Aug 2024 06:12:14 +0000
Message-ID: <338080.rc1735621894@nixpkgs.nixlore.dev>
In-Reply-To: <338080.patch.a88dc205be58@nixpkgs.nixlore.dev>
References: <338080@nixpkgs.nixlore.dev> <338080.patch.a88dc205be58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338080#discussion_r1735621894
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
> @@ -7,12 +7,20 @@
> [...]
> +        hash = "sha256-vfwALzKDBN/tyhZWZs7Llf23yqt7R27FsPtV33884MI=";
> +      }
> +    else
> +      {
> +        url = "https://github.com/realm/SwiftLint/releases/download/${version}/swiftlint_linux.zip";
> +        hash = "sha256-KN9NqH4OC8nbLC53VXMNAnjsTXRKnld28q0RPCAfG2M=";
> +      }
> +  );

I would make this more "updateScript" friendly / Nix idiomatic, i.e. here's an example:

https://github.com/NixOS/nixpkgs/blob/3c7d6a1dbcef3a281b48de2ad62a09dbba708b8a/pkgs/servers/photoprism/libtensorflow.nix#L13-L25
