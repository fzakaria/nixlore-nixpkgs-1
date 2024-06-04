From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: add avxSupport override
Date: Tue, 04 Jun 2024 15:35:39 +0000
Message-ID: <299603.rc1626234045@nixpkgs.nixlore.dev>
In-Reply-To: <299603.patch.2e9c2a5c3c6a@nixpkgs.nixlore.dev>
References: <299603@nixpkgs.nixlore.dev> <299603.patch.2e9c2a5c3c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299603#discussion_r1626234045
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
> +{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools, avxSupport ? true }:

```suggestion
{ stdenv, callPackage, lib, sasl, boost
, Security, CoreFoundation, cctools
, avxSupport ? stdenv.hostPlatform.avxSupport
}:
```
