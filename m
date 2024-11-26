From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix flaky test
Date: Tue, 26 Nov 2024 16:14:29 +0000
Message-ID: <358227.rc1858839473@nixpkgs.nixlore.dev>
In-Reply-To: <358227.patch.f634fa26cc24@nixpkgs.nixlore.dev>
References: <358227@nixpkgs.nixlore.dev> <358227.patch.f634fa26cc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358227#discussion_r1858839473
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -249,7 +250,13 @@ let
> [...]
>  
> -    inherit patches;
> +    patches = patches ++ [
> +      # fixes test failure
> +      (fetchpatch {
> +        url = "https://github.com/nodejs/node/commit/b6fe731c55eb4cb9d14042a23e5002ed39b7c8b7.patch";
> +        hash = "sha256-y45G9Vc58Nh0I+kSS3iRnoZe7se55rk3PVMpgZgPY+U=";
> +      })

This commit is going to get backported to Node.js release lines and won't apply anymore. Instead, let's add it to `20.nix`, `22.nix`, and `23.nix` (we don't run tests on nodejs_18) so it's easier to update Node.js in the future.
