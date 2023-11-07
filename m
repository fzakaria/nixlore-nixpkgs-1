From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts add fa-IR (Persian)
Date: Tue, 07 Nov 2023 01:31:56 +0000
Message-ID: <264409.rc1384235949@nixpkgs.nixlore.dev>
In-Reply-To: <264409.patch.bd9e9e37bf36@nixpkgs.nixlore.dev>
References: <264409@nixpkgs.nixlore.dev> <264409.patch.bd9e9e37bf36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264409#discussion_r1384235949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -934,4 +934,26 @@ rec {
> [...]
> +    pname = "hunspell-dict-fa-ir";
> +    version = "experimental-2022-09-04";
> +    dictFileName = "fa-IR";
> +    readmeFile = "README.md";
> +    src = fetchzip {
> +      url = "https://github.com/nix-julia/lilak-for-nix/releases/download/v3.4-alpha/fa-IR.zip";
> +      hash = "sha256-YYCjmUWnY+UoVf7psUYBObitKQkYv/j/JkH0OsATj5I=";
> +    };

```suggestion
    src = fetchFromGitHub {
      owner = "b00f";
      repo = "lilak";
      rev = "1a80a8e5c9377ac424d29ef20be894e250bc9765";
      hash = "sha256-xonnrclzgFEHdQ9g8ijm0bo9r5a5Y0va52NoJR5d8mo=";
    };
    nativeBuildInputs = [ python3 ];
    buildPhase = ''
      runHook preBuild
      mkdir build
      (cd src && python3 lilak.py)
      mv build/* ./
      # remove timestamp from file
      sed -i 's/^\(## *File Version[^,]*\),.*/\1/' fa-IR.aff
      runHook postBuild
    '';
```

use the github source rather than a private build. add `python3` to the args at the top of the file and this should work.
