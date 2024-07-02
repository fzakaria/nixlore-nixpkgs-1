From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Tue, 02 Jul 2024 22:41:41 +0000
Message-ID: <278079.rc1663244352@nixpkgs.nixlore.dev>
In-Reply-To: <278079.patch.e4eea8374c31@nixpkgs.nixlore.dev>
References: <278079@nixpkgs.nixlore.dev> <278079.patch.e4eea8374c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278079#discussion_r1663244352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -28,11 +28,15 @@
>  , libfido2
>  , hostname
>  , nixosTests
> -, withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl
> +, enableSecurityKey ? !stdenv.hostPlatform.isStatic

```suggestion
, withSecurityKey ? !stdenv.hostPlatform.isStatic
```
we should name things consistently
