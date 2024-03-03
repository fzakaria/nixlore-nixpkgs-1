From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 11:07:30 +0000
Message-ID: <292888.rc1510240164@nixpkgs.nixlore.dev>
In-Reply-To: <292888.rc1510160575@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.rc1510160575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510240164
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    maintainers = with maintainers; [ eliandoran ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "ut-bin";
> +  };
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontFixup = true;

That sounds like a decent plan to me.

runCommand vs. mkDerivation is just a case of using the right tool for the job. runCommand is like a minimal mkDerivation where the intent is to only run one set of commands; without all the phases or even a C compiler. If you're overriding `installPhase` or `buildPhase` and disabling all other phases, you should be using runCommand instead.

If it's just data that does not need patching, symlink it instead.
