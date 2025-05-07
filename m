From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 22:06:59 +0000
Message-ID: <404973.rc2078558057@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078390336@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078390336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078558057
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/default.nix b/pkgs/development/cuda-modules/fixups/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in
> +foldlAttrs (
> +  acc: fileName: fileType:
> +  acc
> +  // optionalAttrs (fileType == "directory") {
> +    ${fileName} = mkFixups (./. + "/${fileName}");
> +  }
> +) { } (readDir ./.)

> They inherit the one from the generic manifest builder:

Good, I guess there's no change then. However, for future, we should remember ourselves whether `override` was made to commute `overrideAttrs` yet (I think it wasn't, which means that, unless we keep applying them inside the generic builder, calling `override` can erase the fixups (Ha! Just now it was actually very convenient to have a word for the function that goes into `overrideAttrs` as opposed to into `override`; not quite the meaning you had implied originally, but it worked))
