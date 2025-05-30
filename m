From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Fri, 30 May 2025 13:31:20 +0000
Message-ID: <408461.rc2115937395@nixpkgs.nixlore.dev>
In-Reply-To: <408461.r2881376794@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.r2881376794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2115937395
X-GitHub-Login: Sigmanificient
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

Although meant to be used by the main binaries, I believe theses shouldn't be hidden within `lib/Binaries` because it create a really weird output:
```
result
├── bin
│   └── y-cruncher
├── lib
│   └── y-cruncher
│       ├── Binaries
│       │   ├── 05-A64 ~ Kasumi
│       │   ├── 08-NHM ~ Ushio
│       │   ...
```
Why not putting them into `bin`, and apply the following:
```nix
preBuild = ''
  substituteInPlace Source/Launcher/Launch_Linux.ipp \
    --replace-fail 'Environment::get_process_directory() + "Binaries/"' \
      '"${placeholder "$out"}/bin"'
```
