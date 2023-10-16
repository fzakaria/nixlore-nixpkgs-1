From: "PanicKk" <PanicKk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains Rider: no usable version of libssl found
Date: Mon, 16 Oct 2023 14:41:07 +0000
Message-ID: <261408.c1764631129@nixpkgs.nixlore.dev>
In-Reply-To: <261408@nixpkgs.nixlore.dev>
References: <261408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261408#issuecomment-1764631129
X-GitHub-Login: PanicKk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe PATH is not meant to be defined via `shellHook`! 

I changed it to this and it seems to be working fine now:
```nix
LD_LIBRARY_PATH = nixpkgs.lib.makeLibraryPath [
    pkgs.openssl
];
```
