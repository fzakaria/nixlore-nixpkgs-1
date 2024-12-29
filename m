From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: 330 -> 331
Date: Sun, 29 Dec 2024 20:25:36 +0000
Message-ID: <368886.rc1899188544@nixpkgs.nixlore.dev>
In-Reply-To: <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
References: <368886@nixpkgs.nixlore.dev> <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368886#discussion_r1899188544
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -129,45 +130,32 @@ stdenv.mkDerivation rec {
>      substituteInPlace src/common/Makefile-common.am \
>        --replace 'TEST_PROGRAM += test-pipe' "" # skip test-pipe because it hangs the build
>  
> +    substituteInPlace src/ws/Makefile-ws.am \
> +      --replace 'TEST_PROGRAM += test-compat' ""
> +
>      substituteInPlace test/pytest/*.py \
>        --replace "'bash" "'${bashInteractive}/bin/bash"

```suggestion
    substituteInPlace src/common/Makefile-common.am \
      --replace-fail 'TEST_PROGRAM += test-pipe' "" # skip test-pipe because it hangs the build

    substituteInPlace src/ws/Makefile-ws.am \
      --replace-fail 'TEST_PROGRAM += test-compat' ""

    substituteInPlace test/pytest/*.py \
      --replace-fail "'bash" "'${bashInteractive}/bin/bash"
```

And above too.
