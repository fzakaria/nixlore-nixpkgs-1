From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Fri, 23 May 2025 15:37:48 +0000
Message-ID: <401680.rc2104853637@nixpkgs.nixlore.dev>
In-Reply-To: <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2104853637
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -876,6 +876,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # needed - and therefore `interfaceVersion` should be incremented.
>      interfaceVersion = 2;
>  
> +    functions = import ./functions/default.nix {

May be worth a bikeshed?

```suggestion
    utils = import ./utils/default.nix {
```

Almost everything is a function around here...
