From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-env-json: init at 0.9.1
Date: Sat, 23 Nov 2024 12:12:05 +0000
Message-ID: <358140.rc1855183103@nixpkgs.nixlore.dev>
In-Reply-To: <358140.rc1855178070@nixpkgs.nixlore.dev>
References: <358140@nixpkgs.nixlore.dev> <358140.rc1855178070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358140#discussion_r1855183103
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-env-json/package.nix b/pkgs/by-name/ba/bash-env-json/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bash-env-json $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/bash-env-json --set PATH ${

is there another not-obvious reason like with full paths in desktop files why prefix is actually better despite things like https://gist.github.com/CMCDragonkai/9b65cbb1989913555c203f4fa9c23374 saying that `one should always try to use --set instead of prefix`?

I can see why it's needed if the program is for example a minecraft launcher and user installed a java version to home.packages instead of overriding java inputs of the luncher package and --prefix lets the launcher see the java package from the home environment.

But this program by the nature of it doesn't need to access user's current path because it is just a bash script that will be used to potentially get the PATH and other variables and set them.
