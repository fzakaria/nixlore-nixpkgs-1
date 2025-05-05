From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix building with llvm, disable more flaky tests
Date: Mon, 05 May 2025 14:36:25 +0000
Message-ID: <401884.rc2073579264@nixpkgs.nixlore.dev>
In-Reply-To: <401884.rc2073574545@nixpkgs.nixlore.dev>
References: <401884@nixpkgs.nixlore.dev> <401884.rc2073574545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401884#discussion_r2073579264
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -37,7 +37,8 @@
>    nlsSupport ? true,
>    osxkeychainSupport ? stdenv.hostPlatform.isDarwin,
>    guiSupport ? false,
> -  withManual ? true,
> +  # Disable the manual since libxslt doesn't seem to parse the files correctly.
> +  withManual ? !stdenv.hostPlatform.useLLVM,

Darwin doesn't get impacted since `useLLVM` is false on Darwin.
