From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.vscode-extensions.ban.spellright: command 'spellright:*' not found
Date: Tue, 29 Oct 2024 08:16:27 +0000
Message-ID: <350960.c2443530831@nixpkgs.nixlore.dev>
In-Reply-To: <350960@nixpkgs.nixlore.dev>
References: <350960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350960#issuecomment-2443530831
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension is also not working on my side, but to be honest I don't understand why this happens. 🙇

My understanding of vscode plug-ins is still at a very basic stage, not even mention right now I have replace it via neovim ...

**This is my debug log:**

1. you can use `Developer: Show Running Extensions` to open the extensions currently run.
2. then you can see the extension ban.spellright keep activating status, which probably illustrate there is a problem with startup script.
3. then found this info in output
```
2024-10-30 07:08:08.318 [info] ExtensionService#_doActivateExtension ban.spellright, startup: false, activationEvent: 'onStartupFinished'
2024-10-30 07:08:08.388 [error] Activating extension ban.spellright failed due to an error:
2024-10-30 07:08:08.388 [error] TypeError: Cannot read properties of null (reading 'Spellchecker')
	at Object.<anonymous> (/nix/store/kbypkgg9br1laj470l4d616fz3c25g01-vscode-extension-ban-spellright-3.0.112/share/vscode/extensions/ban.spellright/lib/bindings.js:46:25)
	at Module._compile (node:internal/modules/cjs/loader:1373:14)
	at Module._extensions..js (node:internal/modules/cjs/loader:1432:10)
	at Module.load (node:internal/modules/cjs/loader:1215:32)
	at Module._load (node:internal/modules/cjs/loader:1031:12)
	at c._load (node:electron/js2c/node_init:2:13801)
	at e._load (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:174:11975)
	at t._load (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:166:28437)
	at i._load (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:158:5023)
	at Module.require (node:internal/modules/cjs/loader:1240:19)
	at require (node:internal/modules/helpers:179:18)
	at Object.<anonymous> (/nix/store/kbypkgg9br1laj470l4d616fz3c25g01-vscode-extension-ban-spellright-3.0.112/share/vscode/extensions/ban.spellright/src/spellright.js:18:18)
	at Module._compile (node:internal/modules/cjs/loader:1373:14)
	at Module._extensions..js (node:internal/modules/cjs/loader:1432:10)
	at Module.load (node:internal/modules/cjs/loader:1215:32)
	at Module._load (node:internal/modules/cjs/loader:1031:12)
	at c._load (node:electron/js2c/node_init:2:13801)
	at e._load (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:174:11975)
	at t._load (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:166:28437)
	at i._load (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:158:5023)
	at Module.require (node:internal/modules/cjs/loader:1240:19)
	at require (node:internal/modules/helpers:179:18)
	at activate (/nix/store/kbypkgg9br1laj470l4d616fz3c25g01-vscode-extension-ban-spellright-3.0.112/share/vscode/extensions/ban.spellright/src/extension.js:19:24)
	at J_._callActivateOptional (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:118:18636)
	at J_._callActivate (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:118:18305)
	at file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:118:16239
	at async S_._activate (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:114:5656)
	at async S_._waitForDepsThenActivate (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:114:5598)
	at async S_._initialize (file:///nix/store/xh9xf2nkl1lm0wlvkp8lpkbhqqr5gpsw-vscodium-1.94.2.24284/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:114:4961)
2024-10-30 07:08:08.416 [info] ExtensionService#_doActivateExtension vscode.emmet, startup: false, activationEvent: 'onLanguage'
```
4. base on the js file, i guess it relevant on binrary haven't been load probably.
    - https://github.com/bartosz-antosik/vscode-spellright/issues/525
    - https://github.com/bartosz-antosik/vscode-spellright/blob/f7b5f5d8f38ebac0fa5445e8d6579852a53ef550/lib/bindings.js#L18
5. I'm still a little confused about debugging using environment variables in node js, but I feel like this problem may occur in automatic recognition of file names (according to my simple impression, this place is the most error-prone)
