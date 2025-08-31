From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages311.bugwarrior not working
Date: Sun, 31 Aug 2025 16:28:22 +0000
Message-ID: <353713.c3240257226@nixpkgs.nixlore.dev>
In-Reply-To: <353713@nixpkgs.nixlore.dev>
References: <353713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353713#issuecomment-3240257226
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages312.bugwarrior` still does not work for me, and `python313Packages.bugwarrior` also has issues:
```
$ nix shell nixpkgs\#python313Packages.bugwarrior
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/g3z13ffr1wzw8m9wivqyni2nbjl956wj-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/g3z13ffr1wzw8m9wivqyni2nbjl956wj-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: future-1.0.0 not supported for interpreter python3.13
```
cc @nbp

I would love to be able to support but am not really knowledgeable about the python ecosystem or nix packaging yet 😅

Update: It appears to be an issue upstream: https://github.com/GothenburgBitFactory/bugwarrior/issues/1030#issuecomment-2086146053

These versions of python + old commits = broken builds. It seems that the solution is to either change to a "development" build, taking from newer git commits, or wait for the 2.0 release, which seems to be the next upcoming version.
