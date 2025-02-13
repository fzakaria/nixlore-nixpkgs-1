From: "SandWoodJones" <SandWoodJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprpolkitagent: authentication dialog does not open
Date: Thu, 13 Feb 2025 17:19:48 +0000
Message-ID: <381785.c2657267604@nixpkgs.nixlore.dev>
In-Reply-To: <381785@nixpkgs.nixlore.dev>
References: <381785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381785#issuecomment-2657267604
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the logs, this bit stands out:
```
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: qrc:/qt/qml/hpa/qml/main.qml: module "org.hyprland.style" is not installed
```
Looking into it `org.hyprland.style` seems to be provided by `hyprland-qt-support`, which was added to nixpkgs by @khaneliman just 2 weeks ago. Updating my flake.lock fixed the issue. Thank you for your time
