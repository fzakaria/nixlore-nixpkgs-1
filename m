From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 18:09:43 +0000
Message-ID: <349470.rc1817899853@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1816066456@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1816066456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817899853
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +        hash = "sha256-a72j9qGjJXnTFeqLez2rhBSArFVYCX+Xs7NQd8CY5Yk=";
> +      };
> +
> +      nativeBuildInputs = [
> +        gradle
> +        arsclib
> +        smali
> +        jcommand

Yup. Nix only cares about references. Every path that is referenced in the drv must be realised before the drv can be realised.

Once a drv is realised, the actual runtime dependencies are based on what is referenced in the resulting output path. It just scans for string references; this is pretty basic and simple but works surprisingly well.

The actual purpose of *buildInputs is to make the packages available in search paths such as `$PATH` for executables. If the build system takes a library out of the pkg-config search path and links it in the binary, that's the references that will draw the library in as a runtime dependency. 

While you could reference the exe directly like that, it's better to use nativeBuildInputs for executables wherever possible in order to get the packages automagically spliced as the correct platform config which is important for cross-compilation. You can enforce this in non-cross scenarios too using `strictDeps = true;` which you should basically always set. If you must interpolate a package or executable thereof directly, always take the package form `buildPackages`. That's not relevant here though.
