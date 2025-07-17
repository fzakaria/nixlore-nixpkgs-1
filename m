From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] releaseTools, vmTools: remove old builders
Date: Thu, 17 Jul 2025 23:14:09 +0000
Message-ID: <423355.rc2214473485@nixpkgs.nixlore.dev>
In-Reply-To: <423355.patch.136ec9668bf8@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev> <423355.patch.136ec9668bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355#discussion_r2214473485
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
> @@ -21,6 +21,11 @@ let
>  in
>  
>  rec {
> +  binaryTarball = throw "removed (8 Jul 2025)";
> +  debBuild = throw "removed (8 Jul 2025)";
> +  makeSourceTarball = throw "removed (8 Jul 2025); use releaseTools.sourceTarball";
> +  mvnBuild = throw "removed (8 Jul 2025)";
> +  rpmBuild = throw "removed (8 Jul 2025)";

Can you make these more like the removal messages in `pkgs/top-level/aliases.nix`? Right now they’d be pretty confusing without a stack trace. (Thankfully it seems like we don’t recurse into here so we don’t need to guard these with an aliases check.)
