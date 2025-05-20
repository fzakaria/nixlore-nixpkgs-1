From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-server: don't depend on nix
Date: Tue, 20 May 2025 13:07:55 +0000
Message-ID: <409022.r2854116171@nixpkgs.nixlore.dev>
In-Reply-To: <409022@nixpkgs.nixlore.dev>
References: <409022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409022#pullrequestreview-2854116171
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approve the changes :+1: 
Only one thing: do we want to factor out `(lib.elem "attic-client" crates)` adding a let expression at the beginning with something like:
```nix
isClient = (lib.elem "attic-client" crates);
```
and perhaps also adding a comment saying that this derivation is used to build the server too? (with the needed overrides)

Not a strong opinion, I just want to collect ideas.
