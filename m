From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corectrl can't find necesarry programs, I think it might be a spelling error in it's package script
Date: Fri, 23 May 2025 18:40:26 +0000
Message-ID: <410256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410256
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the following environment variable should be spelled q***t***WrapperArgs and not q***r***WrapperArgs.
https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs/by-name/co/corectrl/package.nix#L75
I'm not sure as I have never used it before, but seems quite fitting when none of the tools are avaible to corectrl when it tries to launch. I get these errors when running it in the terminal:
```
[23-05-25 20:38:13.932][I] Ignoring QT_STYLE_OVERRIDE environment variable.
[23-05-25 20:38:13.935][I] No translation found for locale en_DK
[23-05-25 20:38:13.935][I] Using en_EN translation.
[23-05-25 20:38:13.936][W] glxinfo command failed
[23-05-25 20:38:13.937][W] glxinfo command failed
[23-05-25 20:38:13.938][W] vulkaninfo command failed
[23-05-25 20:38:13.938][W] glxinfo command failed
[23-05-25 20:38:13.938][W] vulkaninfo command failed
[23-05-25 20:38:14.004][W] Cannot start helper
[23-05-25 20:38:14.004][W] Initialization failed
[23-05-25 20:38:14.004][W] Exiting...
```
When I install `vulkan-tools` via `nix shell nixpkgs#vulkan-tools` the `vulkaninfo` related errors go away.
Can I create a PR for this? Looks like an easy fix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410256
