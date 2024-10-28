From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 16:26:34 +0000
Message-ID: <351917.r2399565379@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#pullrequestreview-2399565379
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of checking `stdenv.system` we should refer to `stdenv.buildPlatform.system` for correctness.

The build for onnxruntime seems to have a similar check in place, so maybe we should copy it from there:
https://github.com/NixOS/nixpkgs/blob/dc402355f7aca5e6177051e5d7a0bea4f7a15748/pkgs/development/libraries/onnxruntime/default.nix#L221-L222

As you can see they also just set `doCheck = false` for this specific case, so we should probably just do the same thing:
```
doCheck = stdenv.buildPlatform.system != "aarch64-linux";
```

(In both packages)
