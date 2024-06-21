From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perforce: upgrade packages
Date: Fri, 21 Jun 2024 20:47:08 +0000
Message-ID: <321564.rc1649416126@nixpkgs.nixlore.dev>
In-Reply-To: <321564.patch.2204ed73c473@nixpkgs.nixlore.dev>
References: <321564@nixpkgs.nixlore.dev> <321564.patch.2204ed73c473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321564#discussion_r1649416126
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
> @@ -63,10 +71,19 @@ let
> [...]
>        mkdir -p $out
>        cp -r bin lib $out
>        addAutoPatchelfSearchPath $out/lib
> +      ln -s "${qtbase}/${qtbase.qtPluginPrefix}" $out/lib/plugins
> +    '';
> +
> +    preFixup = ''
> +      patchelf --clear-symbol-version close $out/bin/p4{v,admin}.bin

Is this supposed to run on macOS? patchelf is a non-macOS thing.
