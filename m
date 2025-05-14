From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Wed, 14 May 2025 18:32:01 +0000
Message-ID: <402318.c2881163359@nixpkgs.nixlore.dev>
In-Reply-To: <402318@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2881163359
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's better to revert than to try to monkeypatch it out temporarily, with the fix not even being as reliable. A little earlier this thread:

> I tested and the zip files that I have are still problematic with this

Especially with the new release coming up, I think it's better to go back to the more predictable `5.45`:
```ShellSession
$ cat OneDrive_1_3-7-2025.zip | file -
/dev/stdin: data
$ file OneDrive_1_3-7-2025.zip
OneDrive_1_3-7-2025.zip: data
$ file --version
file-5.46
magic file from /nix/store/2lnhqdy9zqbzg525hwab9cwfx9kz1cgh-file-5.46/share/misc/magic
$ nix shell github:nixos/nixpkgs/882842d2a908700540d206baa79efb922ac1c33d#file # https://lazamar.co.uk/nix-versions/?package=file&channel=nixpkgs-unstable
$ file OneDrive_1_3-7-2025.zip
OneDrive_1_3-7-2025.zip: Zip archive data, at least v2.0 to extract, compression method=store
$ cat OneDrive_1_3-7-2025.zip | file -
/dev/stdin: Zip archive data, at least v2.0 to extract, compression method=store
$ gh pr checkout 402318
$ nom-build -E '(import ./. {}).file.override { inherit (import <nixpkgs> {}) stdenv zlib updateAutotoolsGnuConfigScriptsHook; }' # cheat a little bit
$ ./result/bin/file ~/Downloads/OneDrive_1_3-7-2025.zip
/home/tomvd/Downloads/OneDrive_1_3-7-2025.zip: Zip archive data, at least v2.0 to extract, compression method=store
$ cat ~/Downloads/OneDrive_1_3-7-2025.zip | ./result/bin/file -
/dev/stdin: data
```
