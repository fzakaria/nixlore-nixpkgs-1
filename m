From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonlight: init at 1.3.9; discord: added option to inject moonlight client mod; maintainers: add ilys
Date: Tue, 04 Feb 2025 14:11:13 +0000
Message-ID: <378711.c2634085830@nixpkgs.nixlore.dev>
In-Reply-To: <378711@nixpkgs.nixlore.dev>
References: <378711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378711#issuecomment-2634085830
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build Discord on Darwin with the Moonlight package by just
repurposing the `postInstall` script for Vencord, but I got an error when
starting Discord:

```console
Uncaught Exception:
Error: Cannot find module '/nix/store/46i8kpi56l31b66lb35hlnznm5ngyr4s-discord-0.0.333/Applications/Discord.app/Contents/Resources/app.asar/injector.js'
at Module._resolveFilename (node:internal/modules/cjs/loader:1232:15)
at s._resolveFilename (node:electron/js2c/browser_init:2:124479)
at node:electron/js2c/browser_init:2:130101
at node:electron/js2c/browser_init:2:130350
at node:electron/js2c/browser_init:2:130354
at BuiltinModule.compileForInternalLoader (node:internal/bootstrap/realm:398:7)
at BuiltinModule.compileForPublicLoader (node:internal/bootstrap/realm:337:10)
at loadBuiltinModule (node:internal/modules/helpers:104:7)
at Module._load (node:internal/modules/cjs/loader:1083:17)
at c._load (node:electron/js2c/node_init:2:16955)
```

Used:
```nix
+ lib.strings.optionalString withMoonlight ''
  mv $out/Applications/${desktopName}.app/Contents/Resources/app.asar $out/Applications/${desktopName}.app/Contents/Resources/_app.asar
  mkdir $out/Applications/${desktopName}.app/Contents/Resources/app.asar
  echo '{"name":"discord","main":"injector.js","private": true}' > $out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json
  echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/Applications/${desktopName}.app/Contents/Resources/app.asar/index.js
'';
```
