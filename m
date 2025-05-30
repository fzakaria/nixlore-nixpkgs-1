From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Fri, 30 May 2025 16:31:19 +0000
Message-ID: <408461.rc2116231504@nixpkgs.nixlore.dev>
In-Reply-To: <408461.rc2115937395@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.rc2115937395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2116231504
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 y-cruncher -t "$out"/lib/y-cruncher/
> +    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t "$out"/lib/y-cruncher/Binaries/

> `Source/Launcher/Launch_Linux.ipp`

I can't seem to find this file in the source files. Can you create a diff with this implemented? I'm all for not having to hide things in `/lib` as a workaround.
