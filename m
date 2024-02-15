From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Thu, 15 Feb 2024 21:43:00 +0000
Message-ID: <289108.rc1491704963@nixpkgs.nixlore.dev>
In-Reply-To: <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev> <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1491704963
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix

```suggestion
    nativeBuildInputs = [ cmake ]
      ++ (lib.optional gpuIsEnabled makeWrapper)
      ++ (lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
        Accelerate
        Metal
      ]));
```
This will provide Apple's Metal and Accelerate libraries, which are the first error encountered when attempting to build on Darwin.
