From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: use llvm-readtapi instead of tapi
Date: Sat, 11 Jan 2025 01:13:16 +0000
Message-ID: <372801.rc1911785161@nixpkgs.nixlore.dev>
In-Reply-To: <372801.rc1911779595@nixpkgs.nixlore.dev>
References: <372801@nixpkgs.nixlore.dev> <372801.rc1911779595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372801#discussion_r1911785161
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -10,36 +10,32 @@ in
> [...]
>              .
>            end
>            | .main_library.reexported_libraries[].names[] |= select([.] | inside($libs) | not)
> -        ' usr/lib/$libSystem > usr/lib/$libSystem~
> -        mv usr/lib/$libSystem~ usr/lib/$libSystem
> +        ' > usr/lib/$libSystem~
> +        # Convert libSystem back to tbd-v4 because not all tooling supports the JSON-based format yet.
> +        llvm-readtapi -delete-input --filetype=tbd-v4 usr/lib/$libSystem~ -o usr/lib/$libSystem

That’s correct. `llvm-readtapi` uses a single dash for most commands and arguments.
```
OVERVIEW: LLVM TAPI file reader and transformer

USAGE: USAGE: llvm-readtapi <command> [-arch <architecture> <options>]* <inputs> [-o <output>]*

COMMANDS:
  -compare compare tapi files for library differences
  -extract extract <architecture> from input file
  -merge   merge the input files that represent the same library
  -remove  remove <architecture> from input file
  -stubify create a tapi file from a dynamic library or framework

OPTIONS:
  --arch=<architecture> specify the <architecture>
  -compact              write compact tapi output file
  -delete-input         delete and replace input file on success
  -delete-private-libraries
                        delete private system dynamic libraries and frameworks
  --filetype=<value>    specify the output file type (tbd-v3, tbd-v4 or tbd-v5)
  -help                 display this help
  --o=<file>            write output to <file>
  -t                    logs each library loaded, useful for debugging problems with search paths where the wrong library is loaded
  -version              print the llvm-readtapi version
  -v                    alias for --version
```
