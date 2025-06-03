From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pythonPackages312.xformers
Date: Tue, 03 Jun 2025 14:46:28 +0000
Message-ID: <412544.c2935692708@nixpkgs.nixlore.dev>
In-Reply-To: <412544@nixpkgs.nixlore.dev>
References: <412544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412544#issuecomment-2935692708
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, if I build with the following it works: 
```
nix-build --arg config "{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ \"12.0\" ]; cudaForwardCompat = false; }" -A python312Packages.xformers --cores 2 .
```

I can build xformers from 92c9e33d73903a07f99fa1a7788a3ccf4208d6cf
