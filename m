From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Fri, 25 Oct 2024 06:17:20 +0000
Message-ID: <349470.rc1816063841@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1816063841
X-GitHub-Login: Atemu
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

This is not a standard location that I know of. Why is this even necessary? Shouldn't the gradle build set the classpath appropriately?

If anything, this should be `opt/` as that's a quite "standard" location for "whatever the fuck the project's file structure is".
