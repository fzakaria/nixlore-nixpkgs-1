From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Tue, 14 Jan 2025 18:59:59 +0000
Message-ID: <371837.c2590885641@nixpkgs.nixlore.dev>
In-Reply-To: <371837@nixpkgs.nixlore.dev>
References: <371837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371837#issuecomment-2590885641
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix we can disable the tests for jackett:

```nix
nixpkgs.overlays = [ 
  (final: prev: { 
    jackett = prev.jackett.overrideAttrs { doCheck = false; }; 
  })
];
```
