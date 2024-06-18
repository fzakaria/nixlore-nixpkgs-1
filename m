From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: Fix shared libraries not being built
Date: Tue, 18 Jun 2024 13:04:36 +0000
Message-ID: <320756.rc1644432600@nixpkgs.nixlore.dev>
In-Reply-To: <320756.patch.104af06196f3@nixpkgs.nixlore.dev>
References: <320756@nixpkgs.nixlore.dev> <320756.patch.104af06196f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320756#discussion_r1644432600
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -11,6 +11,7 @@
>  , config
>  , guiSupport ? false
>  , libX11
> +, enableShared ? true # dlib has a build system that forces the user to choose between either shared or static libraries. See https://github.com/davisking/dlib/issues/923#issuecomment-2175865174

We don't want shared libs wen we target static same as we don't want static libs if we target shared.

```suggestion
, enableShared ? !stdenv.hostPlatform.isStatic # dlib has a build system that forces the user to choose between either shared or static libraries. See https://github.com/davisking/dlib/issues/923#issuecomment-2175865174
```
