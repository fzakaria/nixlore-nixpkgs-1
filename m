From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdotool: init at 0.2.1
Date: Mon, 29 Apr 2024 17:18:36 +0000
Message-ID: <307393.rc1583440848@nixpkgs.nixlore.dev>
In-Reply-To: <307393.rc1583416777@nixpkgs.nixlore.dev>
References: <307393@nixpkgs.nixlore.dev> <307393.rc1583416777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307393#discussion_r1583440848
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdotool/package.nix b/pkgs/by-name/kd/kdotool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  dbus
> +}:
> +
> +let
> +  pname = "kdotool";

I have updated it to use a recursive set.  I tested `finalAttrs` but the `buildRustPackage` builder does not seem to support it.

By the way, is there a place where I can find the current best practices e.g. avoid `repo = pname` and prefer `finalAttrs` etc?
