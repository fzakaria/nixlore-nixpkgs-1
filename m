From: "joshspicer" <joshspicer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add devcontainer CLI
Date: Tue, 26 Dec 2023 21:33:19 +0000
Message-ID: <276208.c1869782654@nixpkgs.nixlore.dev>
In-Reply-To: <276208@nixpkgs.nixlore.dev>
References: <276208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276208#issuecomment-1869782654
X-GitHub-Login: joshspicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! I've tried your suggestion, moving the package under nodePackages (ie `nodePackages.devcontainer`).

https://github.com/NixOS/nixpkgs/commit/1710736a01597fdebfe415148366fbf9e40a6ef6

Can't seem to get it to build though, with the error citing:

```
nix-build -A nodePackages.devcontainer --verbose

...
downloading 'https://cache.nixos.org/nar/1v7147l9i77r708g125cncjm59drgbq6s36g5f6npgc420hhw7f4.nar.xz'...
copying path '/nix/store/16mv7ipba73qn6aads1r2x3vm11bq12x-gnupg-2.4.1' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/0pahzhla94vkv035yi655rqmfx6fmdksrj6iqx4sw8vyvffw7ccd.nar.xz'...
error: suspicious ownership or permission on '/nix/store/28f0dqyzdh5c7myng0n0a7jp2xyc8l9f-addintegrityfields.js' for output 'out'; rejecting this build output
error: 1 dependencies of derivation '/nix/store/jpk8n8h3y7wxqs0idb927b6j8hlwa4ii-devcontainer-0.55.0.drv' failed to build
```

Any idea what needs to be done here?  Strange that i'm not repro'ing with my approach above
