From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_volta_1.1.1_=E2=86=92_2.0.2?=
Date: Sun, 16 Feb 2025 04:38:50 +0000
Message-ID: <381910.c2661241701@nixpkgs.nixlore.dev>
In-Reply-To: <381910@nixpkgs.nixlore.dev>
References: <381910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381910#issuecomment-2661241701
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @JuanoD 

Personally, how I do it, there is likely a better way.

1. change the version number to the desired version 2.0.2 in this case
2. zero out the 2 hashes from the file
3. `hash = "";`
4. `cargoHash = "";`
5. `nix build .#volta`
6. you will get an error 

```
hash mismatch ...
expected "sha-AAAA..."
got "sha256-ZI+3/Xbkg/JaZMLhrJEjaSwjs44fOaiRReM2DUTnkkc="
```

7. take that hash and use it for the `fetchFromGithub... hash`
8. `nix build .#volta`
9. repeat for the second hash and set cargoHash
10. and done. 
11. `./result/bin/volta -h `
