From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 09:57:16 +0000
Message-ID: <281814.rc1458696214@nixpkgs.nixlore.dev>
In-Reply-To: <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458696214
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsync/package.nix b/pkgs/by-name/bs/bsync/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildInputs = [ python3 ];
> +
> +fixupPhase = ''
> +  runHook preFixup
> +
> +  patchShebangs $out/bin/bsync
> +  wrapProgram $out/bin/bsync \
> +    --prefix PATH ":" ${lib.makeLibraryPath [ openssh rsync findutils ]}

Seems like the program wants `which` as well: https://github.com/dooblem/bsync/blob/25f77730750720ad68b0ab2773e79d9ca98c3647/bsync#L158

```suggestion
, findutils
, which
}:

stdenv.mkDerivation {
  pname = "bsync";
  version = "unstable-2023-12-21";

  src = fetchFromGitHub {
    owner  = "dooblem";
    repo   = "bsync";
    rev    = "25f77730750720ad68b0ab2773e79d9ca98c3647";
    hash   = "sha256-k25MjLis0/dp1TTS4aFeJZq/c0T01LmNcWtC+dw/kKY=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm555 bsync -t $out/bin
    runHook postInstall
  '';

nativeBuildInputs = [ makeWrapper ];
buildInputs = [ python3 ];

fixupPhase = ''
  runHook preFixup

  patchShebangs $out/bin/bsync
  wrapProgram $out/bin/bsync \
    --prefix PATH ":" ${lib.makeLibraryPath [ openssh rsync findutils which ]}
```
