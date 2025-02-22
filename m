From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sat, 22 Feb 2025 12:57:44 +0000
Message-ID: <382594.rc1966511508@nixpkgs.nixlore.dev>
In-Reply-To: <382594.patch.6c1f4eab6450@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.patch.6c1f4eab6450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966511508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -102,11 +111,13 @@ buildGoModule rec {
>    # Allow tests that bind or connect to localhost on macOS.
>    __darwinAllowLocalNetworking = true;
>  
> +  pulumiExe = if canExecute then "${placeholder "out"}/bin/pulumi" else "pulumi";

This could probably be a bit clearer if it was not split into two pieces and relied on splicing of the nativeBuildInputs. Something like:

```nix
# Implies cross-compilation so we use pulumi from previous stage.
pulumiExe = if canExecute then "${placeholder "out"}/bin/pulumi" else "${pkgsBuildHost.pulumi}/bin/pulumi";
```
