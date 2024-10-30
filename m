From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: cudaPackages.hasCudaObjects: init
Date: Wed, 30 Oct 2024 13:44:06 +0000
Message-ID: <351679.rc1822670990@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679#discussion_r1822670990
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/test-any-cuda-object/default.nix b/pkgs/development/cuda-modules/test-any-cuda-object/default.nix

1. Location: consider putting this in https://nixos.org/manual/nixpkgs/unstable/#chap-testers or maybe keep it in cudaPackages but inherit in testers
2. Naming: maybe `hasCudaObjects` or `hasCudaCode` or `hasCuda`?
3. Granularity: can be left for later, but the tester could support multiple modes, namely `hasDeviceCode` (as in "any"), `hasPTX` (as in specifically PTX that can be compiled at runtime), `hasSASS` (takes a list, tests that concrete architectures are supported). Except I don't like these three names, say they're placeholders.
4. Regarding passthru-vs-checkPhase: I think we should implement this as a checkPhase hook (because checkPhases absolutely must be separated into their own derivations) but in a way that it's easy to reuse in passthru (because it'll still take ages to separate them...)

CC @ConnorBaker who probably has good ideas regarding the proper signature
