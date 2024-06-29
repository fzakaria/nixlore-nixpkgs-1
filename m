From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: unstable-2023-09-20 -> unstable-2024-06-28
Date: Sat, 29 Jun 2024 11:56:28 +0000
Message-ID: <323333.rc1659788573@nixpkgs.nixlore.dev>
In-Reply-To: <323333.patch.890324d9c7f9@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev> <323333.patch.890324d9c7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333#discussion_r1659788573
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -46,24 +48,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
>    # installCheck tries to build_ext again
>    doInstallCheck = false;
>  
>    postInstall = ''
>      mkdir -p $out/etc/udev/rules.d
> -    cp $src/config/99-glasgow.rules $out/etc/udev/rules.d
> +    cp $src/config/70-cypress.rules $out/etc/udev/rules.d

My PR does not install the `cypress` rules, since i saw the currently packaged version also does not install it even though they're present in the code base. Are they needed?
