From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 22:38:34 +0000
Message-ID: <368726.rc1899024821@nixpkgs.nixlore.dev>
In-Reply-To: <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1899024821
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,205 @@
> [...]
>    ];
>  
> +  doInstallCheck = true;
> +
>    versionCheckProgramArg = [ "--version" ];
>  
> +  passthru = {
> +    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {

Doesn't the test itself already have a platform set?
