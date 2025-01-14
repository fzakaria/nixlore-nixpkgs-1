From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: fix qt version incompatibility
Date: Tue, 14 Jan 2025 21:08:25 +0000
Message-ID: <372918.c2591105960@nixpkgs.nixlore.dev>
In-Reply-To: <372918@nixpkgs.nixlore.dev>
References: <372918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372918#issuecomment-2591105960
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it running on wayland (I assume xwayland) by unsetting `QT_QPA_PLATFORM` :tada: 

```
export QT_PLUGIN_PATH=""; export QML_IMPORT_PATH=""; export NIXPKGS_ALLOW_UNFREE=1; export QT_QPA_PLATFORM=""; nix run nixpkgs#lightburn --impure 
```
