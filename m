From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildFHSEnvBubblewrap` incorrectly includes version string in `pname` of derivation
Date: Fri, 20 Oct 2023 18:06:33 +0000
Message-ID: <262350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262350
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After commits https://github.com/NixOS/nixpkgs/commit/dd0b941381efad86bd92efbdd4e9fb4c238f5c1c and 
https://github.com/NixOS/nixpkgs/commit/055b69b76dc66c24d7b948b2c913eaf438194fbd#diff-61606177a03a1eb20736852c5d456ad6d4da6742367795d1d452a29a6d8605a5, `appimageTools.wrapType2` may produce a derivation with `name` and `pname` set to the same value, both of the form `PACKAGE_NAME-VERSION`, which is unconventional (and will e.g. confuse `lib.getName` and fail someone's `allowUnfreePredicate`😢).

### Steps To Reproduce

Suppose we have

```nix
nix-repl> set = { pname = "osu"; version = "1.0"; src = ""; }

nix-repl> drv = appimageTools.wrapType2 set
```

Before the change (expected):

```nix
nix-repl> drv.pname                                            
error: attribute 'pname' missing

       at «string»:1:1:

            1| drv.pname
             | ^
       Did you mean name?

nix-repl> drv.name
"osu-1.0"
```

After the change (oops):

```nix
nix-repl> drv.pname
"osu-1.0"

nix-repl> drv.name
"osu-1.0"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262350
