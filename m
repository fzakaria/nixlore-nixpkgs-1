From: "lovelymono" <lovelymono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added bevy skein package declaration file
Date: Sat, 05 Apr 2025 09:22:17 +0000
Message-ID: <396259.rc2029822376@nixpkgs.nixlore.dev>
In-Reply-To: <396259.patch.a04697311df2@nixpkgs.nixlore.dev>
References: <396259@nixpkgs.nixlore.dev> <396259.patch.a04697311df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396259#discussion_r2029822376
X-GitHub-Login: lovelymono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];
> +
> +  meta = with lib; {
> +    description = "Convert glTF extras to Bevy Components using reflection";
> +    homepage = "https://github.com/rust-adventure/skein";
> +    license = licenses.mit;

The upstream license is `MIT OR Apache-2.0`, this should be:

```nix
license = with licenses; [ mit asl20 ];
```
