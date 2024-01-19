From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Fri, 19 Jan 2024 17:49:32 +0000
Message-ID: <281881.rc1459440100@nixpkgs.nixlore.dev>
In-Reply-To: <281881.patch.910292224c11@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev> <281881.patch.910292224c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1459440100
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfs-undelete/package.nix b/pkgs/by-name/xf/xfs-undelete/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper tcl-8_6.tclPackageHook ];
> +
> +  tclWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath [ tcl-8_6 ]) ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 xfs_undelete -t $out/bin
> +    runHook postInstall

Found a manpage upstream that might be nice to bring along.

```suggestion
, tcllib
, installShellFiles
}:

stdenv.mkDerivation {
  pname = "xfs_undelete";
  version = "unstable-2023-04-12";

  src =  fetchFromGitHub {
    repo = "xfs_undelete";
    owner = "ianka";
    rev = "9e2f7abf0d3a466328e335d251c567ce4194e473";
    sha256 = "0n1718bmr2lfpwx57hajancda51fyrgyk9rbybbadvd8gypvzmhh";
  };

  buildInputs = [ tcl-8_6 tcllib coreutils ];
  nativeBuildInputs = [ makeWrapper tcl-8_6.tclPackageHook installShellFiles ];

  tclWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath [ tcl-8_6 ]) ];

  installPhase = ''
    runHook preInstall
    
    install -Dm555 xfs_undelete -t $out/bin
    mv xfs_undelete.man xfs_undelete.8
    installManPage xfs_undelete.8
    
    runHook postInstall
```
