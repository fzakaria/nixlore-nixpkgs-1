From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.3.0 -> 22.4.0
Date: Tue, 02 Jul 2024 09:15:58 +0000
Message-ID: <323982.rc1662168178@nixpkgs.nixlore.dev>
In-Reply-To: <323982.patch.28a85a8f9ac2@nixpkgs.nixlore.dev>
References: <323982@nixpkgs.nixlore.dev> <323982.patch.28a85a8f9ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323982#discussion_r1662168178
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -8,16 +8,18 @@ let
> [...]
>      ./use-correct-env-in-tests.patch
>      (fetchpatch2 {
> -      url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
> -      hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
> +      # Fixes OpenSSL 3.0.14 compatibility in tests.
> +      # See https://github.com/nodejs/node/pull/53373
> +      url = "https://github.com/nodejs/node/commit/14863e80584e579fd48c55f6373878c821c7ff7e.patch";
> +      hash = "sha256-I7Wjc7DE059a/ZyXAvAqEGvDudPjxQqtkBafckHCFzo=";

Those fixes have already been backported upstream.
```suggestion
```
