From: "taoky" <taoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayano: init at 0.0.10
Date: Wed, 13 Nov 2024 06:33:16 +0000
Message-ID: <335919.rc1839545674@nixpkgs.nixlore.dev>
In-Reply-To: <335919.patch.53c6ad307287@nixpkgs.nixlore.dev>
References: <335919@nixpkgs.nixlore.dev> <335919.patch.53c6ad307287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335919#discussion_r1839545674
X-GitHub-Login: taoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayano/package.nix b/pkgs/by-name/ay/ayano/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +buildGoModule rec {
> +  pname = "ayano";
> +  version = "0.0.10";

Hi, ayano released `0.1.0` version in Sep 30 and I believe that the version could be updated, with:

```
sha256 = "sha256-W6kwPedeOXZGAUjRmFfNIMJW3vpiRZkRIs1q+GsvJcM=";
```

and

```
vendorHash = "sha256-6C4RYatXcMZxqNiw6nIs3dEdro2S2vL8F8c+t5QeXUs=";
```

Also ayano now requires Go 1.23, though it does not look like an issue in unstable ([as it already uses 1.23 now](https://github.com/NixOS/nixpkgs/blob/081cc2c431912460a96f4b34c3dd9f54eec9597c/pkgs/top-level/all-packages.nix#L11433)).
