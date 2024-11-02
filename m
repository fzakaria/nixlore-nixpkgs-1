From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-kvantum: init at 1.1
Date: Sat, 02 Nov 2024 06:36:41 +0000
Message-ID: <346494.c2452895167@nixpkgs.nixlore.dev>
In-Reply-To: <346494@nixpkgs.nixlore.dev>
References: <346494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346494#issuecomment-2452895167
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I won't change variants, current variant is simpler to configure within home-manager
```nix
let
  variant = "Gruvbox-Dark-Brown";
  pkg = pkgs.gruvbox-kvantum.override {inherit variant;};

  dir = ".config/Kvantum";
in {
  home.file."${dir}/kvantum.kvconfig".source = util.toINI "kvantum.kvconfig" {
    General.theme = variant;
  };
  home.file."${dir}/${variant}".source = "${pkg}/share/Kvantum/${variant}";
}
```
