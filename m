From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.biopython: patch SeqXMLIO parser, refactor
Date: Thu, 09 May 2024 23:32:28 +0000
Message-ID: <310411.rc1596097353@nixpkgs.nixlore.dev>
In-Reply-To: <310411.patch.e2fab2bf9c5a@nixpkgs.nixlore.dev>
References: <310411@nixpkgs.nixlore.dev> <310411.patch.e2fab2bf9c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310411#discussion_r1596097353
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
> @@ -18,15 +19,17 @@ buildPythonPackage rec {
>      hash = "sha256-eOa/t43mMDQDev01/nfLbgqeW2Jwa+z3in2SKxbtg/c=";
>    };
>  
> -  nativeBuildInputs = [
> -    setuptools
> +  patches = [
> +    # cherry-picked from https://github.com/biopython/biopython/commit/3f9bda7ef44f533dadbaa0de29ac21929bc0b2f1
> +    # fixes `IndexError: list index out of range` errors in test_embl7 & test_genbank8

```suggestion
    # fixes SeqXMLIO parser to process all data. remove on next update
```

or something, tho i guess what you have is fine too. was just trying to be explicit that the issue is not with the test but with the parser.
