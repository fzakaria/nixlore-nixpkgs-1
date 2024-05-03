From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Fri, 03 May 2024 19:02:08 +0000
Message-ID: <269518.c2093603012@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2093603012
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come up with a small nixos module which you can import into your on config that applies the changes done in this PR and enables autorun and mouse-actions-gui

```nix
{ ... }:

let
  nixpkgs-with-magui = fetchTarball {
    url = "https://github.com/TomaSajt/nixpkgs/archive/mouse-actions-gui.tar.gz";
    sha256 = "1z8zhsm60hvrrbj56qfbqd1qrj2db7222r2jifz06jhzfj3cdpvd";
  };
  pkgs-with-magui = import nixpkgs-with-magui { system = "x86_64-linux"; };
in
{
  disabledModules = [ "programs/mouse-actions.nix" ];
  imports = [ "${nixpkgs-with-magui}/nixos/modules/programs/mouse-actions.nix" ];

  programs.mouse-actions = {
    enable = true;
    autorun = true;
    package = pkgs-with-magui.mouse-actions-gui;
  };
}
```

Place this file next to your configs, name it something like `magui.nix` and the import it from your configuration with
```nix
{
  imports = [ ./magui.nix ];
}
```
