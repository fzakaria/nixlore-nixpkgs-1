From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lact: Missing libnvidia-ml.so for Nvidia Support
Date: Tue, 25 Feb 2025 10:41:56 +0000
Message-ID: <384739.c2681531860@nixpkgs.nixlore.dev>
In-Reply-To: <384739@nixpkgs.nixlore.dev>
References: <384739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384739#issuecomment-2681531860
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this working by adding `autoAddDriverRunpath` to `nativeBuildInputs`, tested against https://github.com/NixOS/nixpkgs/pull/374771

I also tested this with the service provided by https://github.com/NixOS/nixpkgs/pull/338059

I did this with the following in an overlay
```nix
lact = prev.lact.overrideAttrs (oldAttrs: {
  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ final.autoAddDriverRunpath ];
});
```
