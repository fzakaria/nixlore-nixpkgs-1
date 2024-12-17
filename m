From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Tue, 17 Dec 2024 15:51:05 +0000
Message-ID: <365657.rc1888751310@nixpkgs.nixlore.dev>
In-Reply-To: <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev> <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#discussion_r1888751310
X-GitHub-Login: jackyliu16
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

I'm not sure if it's correct(BC i havn't seem anyone use fromCrate)
but I guess this should belong to fromSource

try to add 
`sourceProvenance = with lib.sourceTypes; [ fromSource ];`
https://nixos.org/manual/nixpkgs/unstable/#lib.sourceTypes.fromSource
