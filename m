From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sat, 22 Feb 2025 12:48:33 +0000
Message-ID: <382594.rc1966510211@nixpkgs.nixlore.dev>
In-Reply-To: <382594.patch.421c26da8cdf@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.patch.421c26da8cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966510211
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
> @@ -3,27 +3,43 @@
> [...]
> -buildGoModule rec {
> -  pname = "pulumi-language-go";
> +let
>    inherit (pulumi) version src;
> +in
> +buildGoModule {
> +  pname = "pulumi-language-go";
> +  inherit version src;

nit, non-blocking:

I find this "avoid `rec` at all costs" odd. I thought there was nothing wrong with rec + inherit directly into the attrset.
