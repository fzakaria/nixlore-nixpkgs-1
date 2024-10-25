From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Fri, 25 Oct 2024 06:25:10 +0000
Message-ID: <349470.rc1816072458@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1816063841@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1816063841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1816072458
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +      };
> +      gradleBuildTask = "fatJar";
> +
> +      preConfigure = ''
> +        ln -sf ${arsclib}/${arsclib.outJar} libs/ARSCLib.jar
> +        ln -sf ${smali}/${smali.outJar} libs/smali.jar
> +        ln -sf ${jcommand}/${jcommand.outJar} libs/JCommand.jar
> +      '';

The gradle script uses the binary libraries with hard coded path relative to the project dir.
