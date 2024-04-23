From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Tue, 23 Apr 2024 10:57:24 +0000
Message-ID: <306048.rc1576056933@nixpkgs.nixlore.dev>
In-Reply-To: <306048.patch.2fb9ca71b099@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev> <306048.patch.2fb9ca71b099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#discussion_r1576056933
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,113 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchYarnDeps
> +, buildGoModule
> +, systemd
> +, yarn
> +, fixup-yarn-lock

```
❯ nix-build -A grafana-alloy
error:
       … while calling the 'abort' builtin

         at /home/flokli/dev/nixos/nixpkgs/lib/customisation.nix:269:13:

          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "fixup-yarn-lock" at /home/flokli/dev/nixos/nixpkgs/pkgs/by-name/gr/grafana-alloy/package.nix:8, did you mean "fixup_yarn_lock"?'
```
