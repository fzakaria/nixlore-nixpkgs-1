From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-plugin-docs: rename from tfplugindocs
Date: Wed, 01 Nov 2023 07:53:27 +0000
Message-ID: <264756.rc1378489595@nixpkgs.nixlore.dev>
In-Reply-To: <264756.patch.dcb886fba705@nixpkgs.nixlore.dev>
References: <264756@nixpkgs.nixlore.dev> <264756.patch.dcb886fba705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264756#discussion_r1378489595
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-plugin-docs/package.nix b/pkgs/by-name/te/terraform-plugin-docs/package.nix
> @@ -19,10 +21,14 @@ buildGoModule rec {
> [...]
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +
>    subPackages = [
>      "cmd/tfplugindocs"
>    ];
>  
> +  allowGoReference = true;

Since the `tfpluginsdocs` binary is wrapped to add go in the PATH, do we really need this?
