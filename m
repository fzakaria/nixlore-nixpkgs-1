From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 18:01:53 +0000
Message-ID: <351917.c2442273470@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#issuecomment-2442273470
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of checking `stdenv.system` we should refer to `stdenv.buildPlatform.system` for correctness.
> 
> The build for onnxruntime seems to have a similar check in place, so maybe we should copy it from there:
> 
> https://github.com/NixOS/nixpkgs/blob/dc402355f7aca5e6177051e5d7a0bea4f7a15748/pkgs/development/libraries/onnxruntime/default.nix#L221-L222
> 
> As you can see they also just set `doCheck = false` for this specific case, so we should probably just do the same thing:
> 
> ```
> doCheck = stdenv.buildPlatform.system != "aarch64-linux";
> ```
> 
> (In both packages)

We already have doCheck as false inside the insightface file: https://github.com/NixOS/nixpkgs/blob/93f69e2950b4ec10985ad2811216684a523ff262/pkgs/development/python-modules/insightface/default.nix#L81 

so, if I add:
`nix
doCheck = stdenv.buildPlatform.system != "aarch64-linux";
`
The build fails.

I think this is related with the python builder (https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md), and disabling doCheck doesn't disable the pythonImportsCheck phase.

PD: I've just commited the refactored version using lib.optionals.
