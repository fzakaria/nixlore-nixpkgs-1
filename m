From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 28 Mar 2024 10:44:45 +0000
Message-ID: <299618.rc1542688896@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1542269909@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1542269909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1542688896
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
> @@ -1,28 +1,48 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bin/lit -t $out/bin
> +    runHook preInstall
> +  '';

There exist an optional `targetPath` value inside `dub.sdl` or `dub.json`, AFAICT defaulting to `./.`. It's where it puts the final binaries and the files inside `copyPath`.

Perhaps some `jq` based manipulation could be done to the file to add/update it and set it to a fixed directory, though I am not certain if this is robust enough.
(You can convert from `.sdl` to `.json` with a `dub` command, so `jq` could be used in either case)
