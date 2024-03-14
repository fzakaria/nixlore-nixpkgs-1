From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rime-japanese
Date: Thu, 14 Mar 2024 10:29:08 +0000
Message-ID: <295527.c1997123331@nixpkgs.nixlore.dev>
In-Reply-To: <295527@nixpkgs.nixlore.dev>
References: <295527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295527#issuecomment-1997123331
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, we can override rimeDataPkgs to do this, don't need to modify rime-data:

```nix
let
  rimeDataPkgs = with pkgs; [
    rime-data
    rime-japanese
  ];
in
{
  i18n.inputMethod.fcitx5.addons = with pkgs; [
    (fcitx5-rime.override { rimeDataPkgs = rimeDataPkgs; })
  ];
  i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [
    (rime.override { rimeDataPkgs = rimeDataPkgs; })
  ];
}
```
