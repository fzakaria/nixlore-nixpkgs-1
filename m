From: "jrmeland" <jrmeland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm: 0.13.1 -> 0.14
Date: Thu, 16 May 2024 12:53:47 +0000
Message-ID: <311534.c2115174166@nixpkgs.nixlore.dev>
In-Reply-To: <311534@nixpkgs.nixlore.dev>
References: <311534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311534#issuecomment-2115174166
X-GitHub-Login: jrmeland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aldoborrero,

I've got a question related to this pkg that I am not sure where else to put. I don't think it is technically a bug. Most likely just my confusion and misunderstanding - I am new to nix.

I have finding it hard to override the version of `llm` used, I want to start using `4o` but this hasn't been merged in ;).

Essentially the problem as far as I can tell is the use of `withPlugins` in conjunction with `overridePythonAttrs`:

```
nix-repl> pkgs.python311Packages.llm.version
[1 built, 0.0 MiB DL]"0.13.1"
```
Ok normal version is 0.13.1

Now override:
```
nix-repl> llm = pkgs.python311Packages.llm.overridePythonAttrs (oldPython: rec {
                version = "0.14";
                src = pkgs.fetchFromGitHub {
                  owner = "simonw";
                  repo = "llm";
                  rev = "refs/tags/0.14";
                  hash = "sha256-CgGVFUsntVkF0zORAtYQQMAeGtIwBbj9hE0Ei1OCGq4="; };
              })
[1 built, 0.0 MiB DL]
nix-repl> llm.version
[1 built, 0.0 MiB DL]"0.14"

nix-repl> :b llm

This derivation produced the following outputs:
  dist -> /nix/store/l8ss6b8q1jbr5pkdqfycp39d309xpi5h-python3.11-llm-0.14-dist
  out -> /nix/store/4dkp2rcfmhrafjkj1kbh8kv8qa82rg0r-python3.11-llm-0.14
[1 built, 0.0 MiB DL]
```
This version works i.e. if I run `llm` from the output then it is version 0.14

BUT, when I go to use plugins...
```
nix-repl> withPlugins = llm.withPlugins []
[1 built, 0.0 MiB DL]
nix-repl> withPlugins.version
[1 built, 0.0 MiB DL]"0.13.1"
nix-repl> withPlugins.installPhase
[1 built, 0.0 MiB DL]"makeWrapper /nix/store/1c4aqpjimaq0i8phr1a8hjz269n5572h-python3.11-llm-0.13.1/bin/llm $out/bin/llm \\\n  --prefix PYTHONPATH : \"/nix/store/1c4aqpjimaq0i8phr1a8hjz269n5572h-python3.11-llm-0.13.1/lib/python3.11/site-packages:$PYTHONPATH\"\nln -sfv /nix/store/1c4aqpjimaq0i8phr1a8hjz269n5572h-python3.11-llm-0.13.1/lib $out/lib\n"
```
The version is back to the default, presumably because `${llm}` has already been interpolated before I have run `overridePythonAttrs`



Do you have any recommendations for how to do this override? Or, ways this pkg could be structured to more easily facilitate overriding?

Thank you!
