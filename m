From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sunxi-tools during cross-compilation
Date: Wed, 15 Jan 2025 16:24:59 +0000
Message-ID: <374078.c2593379296@nixpkgs.nixlore.dev>
In-Reply-To: <374078@nixpkgs.nixlore.dev>
References: <374078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374078#issuecomment-2593379296
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try
```nix
preBuild = ''
  substituteInPlace Makefile --replace-fail 'pkg-config' '${stdenv.cc.targetPrefix}pkg-config'
'';
```
