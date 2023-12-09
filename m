From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnome-resources: init at 1.2.1
Date: Sat, 09 Dec 2023 07:51:15 +0000
Message-ID: <272993.rc1421323095@nixpkgs.nixlore.dev>
In-Reply-To: <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev> <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993#discussion_r1421323095
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  wrapperPath = lib.makeBinPath ([
> +    dmidecode
> +  ]);
> +
> +  postFixup = ''
> +    # Ensure all dependencies are in PATH
> +    wrapProgram $out/bin/resources \
> +      --prefix PATH : "${wrapperPath}"

This introduces double wrapper. At least you should add it to the gapps wrapper. I would prefer to patch the path directly. See https://github.com/NixOS/nixpkgs/pull/272899/files#diff-fae1573573a7335447ad23a3de60070fe61024bc57067ccb4a69e64ad1d5d1eeR112 for example.
