From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sun, 09 Jun 2024 22:39:00 +0000
Message-ID: <317900.c2156821008@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2156821008
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the default make target that nix runs? I think it's trying to build the mac app or something... 

The only place the current error could come from is `contrib/mac/app/Makefile` within the Julia source, which is for building the dmg file.

```makefile
 529   │ app:
 530   │     $(MAKE) -C contrib/mac/app
 531   │     @mv contrib/mac/app/$(JULIA_BINARYDIST_FILENAME).dmg $(BUILDROOT)
```
