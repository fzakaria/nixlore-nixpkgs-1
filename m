From: "renpenguin" <renpenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Tue, 17 Dec 2024 16:51:37 +0000
Message-ID: <365657.rc1888878857@nixpkgs.nixlore.dev>
In-Reply-To: <365657.rc1888751310@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev> <365657.rc1888751310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#discussion_r1888878857
X-GitHub-Login: renpenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-H5mynKJ6LY1+Izl9JfQQnStdDr1Z2TlA2r7XAXNNgpA=";
> +  };
> +
> +  cargoHash = "sha256-vqjNgQ4xYduI3BczPnpNqFxNWkQhdBsCdLLAUIjxHic=";
> +
> +  meta = {

`display3d`'s github source currently doesn't have a Cargo.lock, but the crates.io version does, so only fetchCrate builds successfully

[`xq` also uses fetchCrate](https://github.com/NixOS/nixpkgs/blob/275baaeee3b73087ef3de602c583e0b48399f551/pkgs/by-name/xq/xq/package.nix), that's the package.nix that i used as a template. `xq`'s source is also available on github, which leads me to understand that it doesn't matter where the source is pulled from
