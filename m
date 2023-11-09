From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 06:26:49 +0000
Message-ID: <261947.rc1387539302@nixpkgs.nixlore.dev>
In-Reply-To: <261947.patch.92b2cbc6a438@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.patch.92b2cbc6a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1387539302
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -3,7 +3,7 @@
>  , langAda ? false
>  , langObjC ? stdenv.targetPlatform.isDarwin
>  , langObjCpp ? stdenv.targetPlatform.isDarwin
> -, langD ? false
> +, langD ? false, gdc ? null

```suggestion
, langD ? false, gdc-bootstrap
```

1. I'm not sure what the purpose of the `? null` is since `gdc` is in `all-packages.nix`.
2. It's probably better to call the parameter `gdc-bootstrap`, like `gnat` does.  That way if somebody forgets to provide it explicitly or via an override, the failure mode is "missing parameter `gdc-bootstrap`" instead of having to hunt down some "`infinite recursion detected`".
