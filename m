From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Wed, 12 Feb 2025 23:47:07 +0000
Message-ID: <381588.rc1953565134@nixpkgs.nixlore.dev>
In-Reply-To: <381588.patch.3fd2f9b036c9@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev> <381588.patch.3fd2f9b036c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#discussion_r1953565134
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -1,51 +1,70 @@
> [...]
> -  passthru.skipBulkUpdate = true;
> +  pythonImportsCheck = [ "pomegranate" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [

Can't we also use `disabledTests` for these?
