From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Wed, 11 Jun 2025 07:44:51 +0000
Message-ID: <400317.c2961590108@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2961590108
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SamueleFacenda, I tried to use your overlay https://github.com/SamueleFacenda/nixos-config/blob/main/overlays/jetbrains-plugins.nix to get the plugin `17718` working, but still got the error:

```
error: builder for '/nix/store/7dvhznsc7h34lq50chc40nk156hi76qd-jetbrains-plugin-17718.drv' failed with exit code 2;
       last 9 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/12i5l4aj9v100gxq0vxxy0piywsbnpc6-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > expr: syntax error: unexpected argument '41911289'
       For full logs, run:
         nix log /nix/store/7dvhznsc7h34lq50chc40nk156hi76qd-jetbrains-plugin-17718.drv
error: 1 dependencies of derivation '/nix/store/9a985hnka40m2n5msnwfdi8r2zgilf1m-phpstorm-with-plugins-2025.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1wdpc55dlkd9libs1i9pal4xmdwxjwys-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x80frgq998705n2i06pwik49kdld2l53-phpstorm-with-plugins-2025.1.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1whbma4vvmljrga86yvs8n7jd7p68nnb-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zl7vrrh7j2ijj3fhg9nnzzi3g627gq0s-nixos-system-caliban-25.11.20250605.d3d2d80.drv' failed to build
```

I tried to add overlays support in https://github.com/pbek/nixcfg/commit/f5787bb70ed10cadd8d6005de068a27231e5e664 and added your overlay in https://github.com/pbek/nixcfg/commit/6a54087302f27debbb041f7f844920c28d477b40.
🤔
