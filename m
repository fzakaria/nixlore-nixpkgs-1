From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-react-app: drop
Date: Sat, 17 May 2025 16:43:12 +0000
Message-ID: <407895.rc2094164030@nixpkgs.nixlore.dev>
In-Reply-To: <407895.rc2094098585@nixpkgs.nixlore.dev>
References: <407895@nixpkgs.nixlore.dev> <407895.rc2094098585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407895#discussion_r2094164030
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -86,7 +86,7 @@ mapAliases {
>    inherit (pkgs) configurable-http-proxy; # added 2023-08-19
>    copy-webpack-plugin = throw "copy-webpack-plugin was removed because it is a JS library, so your project should lock it with a JS package manager instead."; # Added 2024-12-16
>    inherit (pkgs) cordova; # added 2023-08-18
> -  inherit (pkgs) create-react-app; # added 2023-09-25
> +  create-react-app = throw "create-react-app was removed because it was deprecated. Upstream suggests using a framework for React."; # added 2023-09-25

node-packages/aliases.nix is for making old `nodePackages.foo` usages point to the top-level `foo` package.

So if you only add the `throw` to the node aliases package, it will only throw if you use `nodePackages.foo`. `foo` will not throw you custom message.

You should move the `throw` part to `pkgs/by-name/aliases.nix`
