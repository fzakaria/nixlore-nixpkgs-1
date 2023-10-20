From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Fri, 20 Oct 2023 11:35:10 +0000
Message-ID: <261798.rc1366856352@nixpkgs.nixlore.dev>
In-Reply-To: <261798.rc1364307789@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.rc1364307789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1366856352
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -371,7 +373,7 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
>    '';
>  
> -  outputs = [ "out" "man" "dev" ];
> +  outputs = [ "out" "dev" ] ++ (lib.optional (!onlyLibs) "man");

OK.
