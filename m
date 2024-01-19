From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 09:19:31 +0000
Message-ID: <281814.rc1458638732@nixpkgs.nixlore.dev>
In-Reply-To: <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458638732
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsync/package.nix b/pkgs/by-name/bs/bsync/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 bsync -t $out/bin
> +    runHook postInstall
> +  '';
> +

I had a look at upstream. The program seems to have a bunch of runtime dependencies, that we'll need to add to the `$PATH` of the program. These ones were the ones I found, but there might be something I've overlooked. You'll have to add the packages referenced to the arguments up top as well.

```suggestion

nativeBuildInputs = [ makeWrapper ];
buildInputs = [ python3 ];

fixupPhase = ''
  runHook preFixup

  patchShebangs $out/bin/bsync
  wrapProgram $out/bin/bsync \
    --prefix PATH ":" ${lib.makeLibraryPath [ openssh rsync findutils ]}

  runHook postFixup
'';

```
