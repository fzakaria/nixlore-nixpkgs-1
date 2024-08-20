From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Tue, 20 Aug 2024 13:37:48 +0000
Message-ID: <335625.c2298885767@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2298885767
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested like https://github.com/JohnRTitor/nix-conf/commit/c51d90fb1d5a3a37c73aef5024015b35166aa596

In `flake.nix`:
```
inputs.uwsm-test-nixpkgs.url = "github:NixOS/nixpkgs/refs/pull/335625/merge";
```

In `configuration.nix`:
```nix
  imports = [
    "${inputs.uwsm-test-nixpkgs}/nixos/modules/programs/wayland/uwsm.nix"
  ];
```

Display Manager (in my case GDM) should show an option Hyprland (UWSM) if configured properly.
