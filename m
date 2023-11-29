From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Wed, 29 Nov 2023 18:45:18 +0000
Message-ID: <270974.rc1409725454@nixpkgs.nixlore.dev>
In-Reply-To: <270974@nixpkgs.nixlore.dev>
References: <270974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270974#discussion_r1409725454
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/test.nix b/pkgs/tools/misc/pastebinit/test.nix
> @@ -0,0 +1,25 @@
> [...]
> +, cacert
> +, wget
> +}:
> +runCommand "pastebinit-test" { nativeBuildInputs = [ pastebinit cacert wget ]; } ''
> +  export USER="nixpkgs-pastebinit-test"
> +  teststring="test from pastebinit"
> +  for pastebin in $(pastebinit -l | sed 1d | cut -d' ' -f2); do
> +    echo "Trying $pastebin"

Hmm, did this work for you? I'm getting:
```
$ nix-build . -A pastebinit.tests
(...)
Trying dpaste.com
Failed to contact the server: <urlopen error [Errno -3] Temporary failure in name resolution>
error: builder for '/nix/store/gilyr1i9jz31mr6y8lx48vgmgvshlwaj-pastebinit-test.drv' failed with exit code 1;
```
As much as I like automated tests, perhaps we should skip the integration tests for now. Perhaps create a local end-to-end test as soon as someone packages a pastebin server for nixos? :)
