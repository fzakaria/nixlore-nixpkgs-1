From: "jpcregan" <jpcregan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Fri, 21 Mar 2025 17:04:55 +0000
Message-ID: <391341.c2743958301@nixpkgs.nixlore.dev>
In-Reply-To: <391341@nixpkgs.nixlore.dev>
References: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341#issuecomment-2743958301
X-GitHub-Login: jpcregan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@jpcregan](https://github.com/jpcregan) Have you tried with any other electron-based applications? Does it do the same behaviour?

Discord and VSCodium work fine, VSCodium having the exact same format URL Handler file.

`diff code.desktop codium.desktop`:
```diff
5c5
< Exec=code %F
---
> Exec=codium %F
7c7
< Icon=vscode
---
> Icon=vscodium
9c9
< Name=Visual Studio Code
---
> Name=VSCodium
11c11
< StartupWMClass=Code
---
> StartupWMClass=vscodium
16,17c16,17
< Exec=code --new-window %F
< Icon=vscode
---
> Exec=codium --new-window %F
> Icon=vscodium
```
`diff code-url-handler.desktop codium-url-handler.desktop`:
```diff
4c4
< Exec=code --open-url %U
---
> Exec=codium --open-url %U
6c6
< Icon=vscode
---
> Icon=vscodium
8,9c8,9
< MimeType=x-scheme-handler/vscode
< Name=Visual Studio Code - URL Handler
---
> MimeType=x-scheme-handler/vscodium
> Name=VSCodium - URL Handler
12c12
< StartupWMClass=Code
---
> StartupWMClass=vscodium
```
