From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] deno.fetchDeps: init
Date: Sat, 23 Nov 2024 22:55:01 +0000
Message-ID: <358252.c2495679635@nixpkgs.nixlore.dev>
In-Reply-To: <358252@nixpkgs.nixlore.dev>
References: <358252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358252#issuecomment-2495679635
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experimenting with how the API should look like for an application that uses Deno, and this is what I've come up with for now:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  deno,
  jq,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "studio-pack-generator";
  version = "0.5.12";

  src = fetchFromGitHub {
    owner = "jersou";
    repo = "studio-pack-generator";
    rev = "v0.5.12";
    hash = "sha256-pfrF/jydpLF5o3aacQ33o5/kUcXooXTb3+ggX7+u+3s=";
  };

  nativeBuildInputs = [ 
    jq 
    deno.setupHook 
    deno.compileHook 
  ];
  
  denoEntrypoints = [ "studio_pack_generator.ts" ];

  denoDeps = deno.fetchDeps {
    inherit (finalAttrs) pname src denoEntrypoints;
    hash = "sha256-UFR3oiJspzRYQni4o5yhi00kufpckTmWdAilR62e+xk=";
  };

  denoCompileFlags = [
    "--allow-all"
    "--unstable"
  ];
})
```
A couple of design notes:

* No `buildDenoApplication` of any sort since Deno can be used in a lot of different contexts, including as a task runner, a package manager, or a fully fledged flamework for an application. A modular approach would be better here.

* `deno.setupHook` would prepare the Deno cache and copy the vendored node_modules/ and vendor/ directories to the source root

* `deno.compileHook` would run `deno compile --cached-only --vendor --node-modules-dir <denoCompileFlags> <entrypoints>` and then mark built files as `stripExclude` to avoid removing all the embedded JS code within "compiled" binaries

* Perhaps more hooks would be needed for, for example, running Deno tasks like `deno task build`
