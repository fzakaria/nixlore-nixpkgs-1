From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `magma` doesn't set GPU_TARGET properly
Date: Sat, 16 Mar 2024 16:23:17 +0000
Message-ID: <296458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296458
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this check here: https://bitbucket.org/icl/magma/src/e37a7b228a35a6c6ddfeb7c49545d73f913305fa/CMakeLists.txt#lines-388

```cmake
      if ( GPU_TARGET MATCHES gfx${GFX} )
```

expects `GPU_TARGET` to start with `gfx`, but nixpkgs sets it with `gfx` stripped

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296458
