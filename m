From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 03 Jun 2025 16:17:57 +0000
Message-ID: <407434.c2936185594@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2936185594
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emanueljg I looked into the insidious-companion build and I couldn't quite find the source of the issue, but I could find a fix.
```nix
  invidious-companion-cli-linux = buildDenoPackage {
    pname = "invidious-companion-cli";
    version = "";
    denoDepsHash = "sha256-z78m/Na2jvUARi4cTQvtFnD6iF7YX9Vzh2D6DBSj/HA=";
    src = fetchFromGitHub {
      owner = "iv-org";
      repo = "invidious-companion";
      rev = "a34c27ff63e51f9e3adc0e8647cd12382f8f1ffe";
      hash = "sha256-/S8F7G8li12k0objsdFuh+mle6p2mk8zNUUCrG9hgns=";
    };
    binaryEntrypointPath = "src/main.ts";
    # the compile flags are copied from the repo
    denoCompileFlags = [
      "--include=./src/lib/helpers/youtubePlayerReq.ts"
      "--include=./src/lib/helpers/getFetchClient.ts"
      "--allow-import=github.com:443,jsr.io:443,cdn.jsdelivr.net:443,esm.sh:443,deno.land:443"
      "--allow-net"
      "--allow-env"
      "--allow-read"
      "--allow-sys=hostname"
      "--allow-write=/var/tmp/youtubei.js"
    ];
    denoInstallFlags = [
      "--allow-scripts"
      "--frozen"
      "--cached-only"
      "--entrypoint" # <- the important bit
      "src/main.ts"
    ];
    targetSystem = "x86_64-linux";
  };
```
By specifying the entrypoint in the install flags explicitly, all dependencies get installed the first time around.

I added this to the tests.

I didn't find out why this happens in deno. The same thing happens when running `deno install` normally in the repo. the `crypto/aes` package for some reason  does not get installed, even though it is listed in the deno.json and deno.lock. only when running `deno run`, it actually gets installed.

I thought it would be related to dynamic imports, but I could not find evidence for that. There are dynamic imports in the repo, but the modules that import `crypto/aes` seemed to be imported statically.
