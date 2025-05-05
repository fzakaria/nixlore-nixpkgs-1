From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix building with llvm, disable more flaky tests
Date: Mon, 05 May 2025 14:33:51 +0000
Message-ID: <401884.rc2073574545@nixpkgs.nixlore.dev>
In-Reply-To: <401884.patch.95083051ec8c@nixpkgs.nixlore.dev>
References: <401884@nixpkgs.nixlore.dev> <401884.patch.95083051ec8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401884#discussion_r2073574545
X-GitHub-Login: SuperSandro2000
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

Last minute thought: I initially wanted to merge this but then I asked myself how this interacts with darwin? Does it disable the manual there?
