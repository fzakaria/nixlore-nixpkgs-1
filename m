From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Sun, 29 Jun 2025 01:44:18 +0000
Message-ID: <391341.c3016213912@nixpkgs.nixlore.dev>
In-Reply-To: <391341@nixpkgs.nixlore.dev>
References: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341#issuecomment-3016213912
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkaramuk You'll want to use `overrideAttrs`. So you want something like

```nix
(pkgs.vscode.overrideAttrs {
  desktopItems = lib.map
    (i: if i.meta.name == "code-url-handler.desktop" then
      i.overrideAttrs (final: prev: { text = lib.strings.replaceStrings [ "StartupWMClass=Code\n" ] [ "" ] prev.text; })
      else i)
    prev.desktopItems;
})
```
as the package you add to your environment (instead of just plain `pkgs.vscode`).

You'll wanna look up any of the great explainers on `override` and `overrideAttrs` regardless though. They're really powerful tools to have available to you.
