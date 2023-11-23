From: "johnfactotum" <johnfactotum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foliate: 2.6.4 -> 3.0.1
Date: Thu, 23 Nov 2023 02:36:55 +0000
Message-ID: <267929.rc1402866791@nixpkgs.nixlore.dev>
In-Reply-To: <267929.patch.fb87c6f737b6@nixpkgs.nixlore.dev>
References: <267929@nixpkgs.nixlore.dev> <267929.patch.fb87c6f737b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267929#discussion_r1402866791
X-GitHub-Login: johnfactotum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -1,43 +1,70 @@
> [...]
> +    gtk4
> +    webkitgtk_6_0
>    ];
>  
> +  postFixup = ''
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped
> +    ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
> +  '';

These aren't needed anymore. In v3.0, the executable is called `foliate`, and it doesn't use GJS's package module, so setting `imports.package._findEffectiveEntryPointName` won't do anything.
