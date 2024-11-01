From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Fri, 01 Nov 2024 16:23:51 +0000
Message-ID: <352621.c2452166986@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2452166986
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ file /Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader
/Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader: Mach-O 64-bit arm64e 00) executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
$ /Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader      
zsh: segmentation fault  /Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader
```
The nix version gives `Mach-O 64-bit arm64e 00) executable`, the upstream release binary gives ~~`Mach-O 64-bit arm64e (caps: PAC00) executable`~~ `Mach-O universal binary with 2 architectures: [x86_64:\012- Mach-O 64-bit x86_64 executable`.
