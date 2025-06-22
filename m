From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Sun, 22 Jun 2025 15:57:06 +0000
Message-ID: <391341.c2994290491@nixpkgs.nixlore.dev>
In-Reply-To: <391341@nixpkgs.nixlore.dev>
References: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341#issuecomment-2994290491
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled into this today and tracked it down to an issue with the vscode desktop files. This has been tackled before in upstream ([https://github.com/Microsoft/vscode/issues/61989](https://github.com/Microsoft/vscode/issues/61989)) but the update hasnt been reflected in the nixpkgs package. It boils down to the `StartupWMClass` field of the desktop files. VSCode has two desktop files so that they can support URL handling (opening vscode://<file> in vscode). The nix package defines both of these and has `StartupWMClass` defined as `Code` for both which causes the desktop to inconsistently link the desktop files and the windows. Removing `StartupWMClass` from the URL handler desktop item (as upstream has done) should do the trick.

An override to the `desktopItems` attribute like so
```nix
desktopItems = lib.map
  (i: if i.meta.name == "code-url-handler.desktop" then
    i.overrideAttrs (final: prev: { text = lib.strings.replaceStrings [ "StartupWMClass=Code\n" ] [ "" ] prev.text; })
    else i)
  prev.desktopItems;
```
Seems to do the trick in the mean time.

It's also worth noting that as per spec (https://gitlab.freedesktop.org/xdg/startup-notification/-/blob/master/doc/startup-notification.xml?ref_type=heads#L179) StartupWMClass is case-sensitive and from what I can tell the WM class the vscode uses is `code` not `Code`. So it might also make sense to deviate from upstream here for correctness. Though it seems that desktop environments don't actually enforce the case-sensitivity so it doesn't matter too much at the end of the day.
