From: "dstathis" <dstathis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dqlite: build fail with "conflicting types for 'float_t'; have 'double'"
Date: Tue, 08 Jul 2025 18:53:15 +0000
Message-ID: <422385.c3049980409@nixpkgs.nixlore.dev>
In-Reply-To: <422385@nixpkgs.nixlore.dev>
References: <422385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422385#issuecomment-3049980409
X-GitHub-Login: dstathis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this

```
  nixpkgs.overlays = [ 
    (final: prev:
      {
        dqlite = prev.dqlite.overrideAttrs (old: {
          patches = (old.patches or []) ++ [
            (prev.fetchpatch {
              url = "https://github.com/canonical/dqlite/commit/be453628ce782167f6652c055e600908e2641da7.patch?full_index=1";
              hash = "sha256-5DvZ1TW6QmE/heh/RjV395gSgwKM5XnqxqznfYQPC/Y=";
            })  
          ];
        });
      }   
    )   
  ];
```

but lxd failed to start with

`Error: Failed to start dqlite server: raft_start(): io: LZ4 not available`

I don't know if I did the patch right, but if I did, then it looks like the patch is somehow breaking dqlite.
