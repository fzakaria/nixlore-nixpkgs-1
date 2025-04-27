From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vrcx: Build from source
Date: Sun, 27 Apr 2025 14:47:37 +0000
Message-ID: <402174.c2833494479@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174#issuecomment-2833494479
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately a library VRCX uses requires the dotnet executable being present in $PATH at runtime, not sure if I can do anything about that. I'm pretty sure the AppImage has this requirement too.
```
App threw an error during load
Error: .NET installation not found at /usr/lib/dotnet
    at initialize (/nix/store/8fdbaf63z03gxf2xna2z4s3g4prxffxv-vrcx-2025.03.01/share/vrcx/resources/app.asar.unpacked/node_modules/node-api-dotnet/init.js:80:23)
    at Object.<anonymous> (/nix/store/8fdbaf63z03gxf2xna2z4s3g4prxffxv-vrcx-2025.03.01/share/vrcx/resources/app.asar.unpacked/node_modules/node-api-dotnet/net9.0.js:2:18)
    at Module._compile (node:internal/modules/cjs/loader:1544:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1629:10)
    at Module.load (node:internal/modules/cjs/loader:1282:32)
    at Module._load (node:internal/modules/cjs/loader:1103:12)
    at c._load (node:electron/js2c/node_init:2:16955)
    at Module.require (node:internal/modules/cjs/loader:1305:19)
    at require (node:internal/modules/helpers:182:18)
    at Object.<anonymous> (/nix/store/8fdbaf63z03gxf2xna2z4s3g4prxffxv-vrcx-2025.03.01/share/vrcx/resources/app.asar.unpacked/build/Electron/VRCX-Electron.cjs:5:16)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: .NET installation not found at /usr/lib/dotnet
    at initialize (/nix/store/8fdbaf63z03gxf2xna2z4s3g4prxffxv-vrcx-2025.03.01/share/vrcx/resources/app.asar.unpacked/node_modules/node-api-dotnet/init.js:80:23)
    at Object.<anonymous> (/nix/store/8fdbaf63z03gxf2xna2z4s3g4prxffxv-vrcx-2025.03.01/share/vrcx/resources/app.asar.unpacked/node_modules/node-api-dotnet/net9.0.js:2:18)
    at Module._compile (node:internal/modules/cjs/loader:1544:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1629:10)
    at Module.load (node:internal/modules/cjs/loader:1282:32)
    at Module._load (node:internal/modules/cjs/loader:1103:12)
    at c._load (node:electron/js2c/node_init:2:16955)
    at Module.require (node:internal/modules/cjs/loader:1305:19)
    at require (node:internal/modules/helpers:182:18)
    at Object.<anonymous> (/nix/store/8fdbaf63z03gxf2xna2z4s3g4prxffxv-vrcx-2025.03.01/share/vrcx/resources/app.asar.unpacked/build/Electron/VRCX-Electron.cjs:5:16)
```
