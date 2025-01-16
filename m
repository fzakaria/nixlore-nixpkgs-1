From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_bash-language-server_5.4.0_=E2=86=92_5.4.3?=
Date: Thu, 16 Jan 2025 08:48:24 +0000
Message-ID: <374172.c2594904793@nixpkgs.nixlore.dev>
In-Reply-To: <374172@nixpkgs.nixlore.dev>
References: <374172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374172#issuecomment-2594904793
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex maybe you could help here a bit? Upstream updated their pnpm lockfile version to `9`, and now I'm getting modules not found errors when trying to build:

```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> @ compile /build/source
> tsc -b "server"

Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Packages are copied from the content-addressable store to the virtual store.
  Content-addressable store is at: /build/tmp.x4sQWXnYVr/v3
  Virtual store is at:             ../../nix/store/pm7sd3s45y53sv8w4754knnama0i96jd-bash-language-server-5.4.3/lib/bash-language-server/node_modules/.pnpm
Progress: resolved 0, reused 1, downloaded 0, added 0
.                                        |  WARN  deprecated eslint@8.57.1
Progress: resolved 0, reused 1, downloaded 0, added 0
Progress: resolved 306, reused 306, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_META  Failed to resolve @babel/core@7.22.6 in package mirror /build/tmp.NgkJIvyajS/.cache/pnpm/metadata-v1.3/registry.npmjs.org/@babel/core.json

This error happened while installing a direct dependency of /build/source
Progress: resolved 306, reused 306, downloaded 0, added 0
```

Upstream mentions letting the Pnpm `postinstall` scripts install dependencies for subpackages, but that didn't help - I tried:

```patch
diff --git i/pkgs/by-name/ba/bash-language-server/package.nix w/pkgs/by-name/ba/bash-language-server/package.nix
index 3a0414e777f2..876c8d09f03d 100644
--- i/pkgs/by-name/ba/bash-language-server/package.nix
+++ w/pkgs/by-name/ba/bash-language-server/package.nix
@@ -21,14 +21,18 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   pnpmWorkspaces = [ "bash-language-server" ];
+  pnpmInstallFlags = [
+    "--no-ignore-scripts"
+  ];
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs)
       pname
       version
       src
       pnpmWorkspaces
+      pnpmInstallFlags
       ;
-    hash = "sha256-lRfVM20c2OMbPk/dUiuEv07Fu6UujM42xJ5Uc9SpQa4=";
+    hash = "sha256-majJLW2OXak+ygFyk80OAytyFnEtw7OjB1/crZe+jcg=";
   };
 
   nativeBuildInputs = [
```

And with it:

```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> @ compile /build/source
> tsc -b "server"

Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Packages are copied from the content-addressable store to the virtual store.
  Content-addressable store is at: /build/tmp.TQoUpzSDJn/v3
  Virtual store is at:             ../../nix/store/r6a386ds8nhsrcg8j1m7gnpdjndg91a0-bash-language-server-5.4.3/lib/bash-language-server/node_modules/.pnpm
Progress: resolved 0, reused 1, downloaded 0, added 0
.                                        |  WARN  deprecated eslint@8.57.1
Progress: resolved 0, reused 1, downloaded 0, added 0
Progress: resolved 311, reused 311, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_META  Failed to resolve @babel/core@7.22.6 in package mirror /build/tmp.6pRtaCSf25/.cache/pnpm/metadata-v1.3/registry.npmjs.org/@babel/core.json

This error happened while installing a direct dependency of /build/source
Progress: resolved 311, reused 311, downloaded 0, added 0
```

The current build phase of this package is basically `pnpm compile server`.
