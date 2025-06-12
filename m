From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: Cannot run winetricks: error loading libadwaita-1.so.0
Date: Thu, 12 Jun 2025 12:44:13 +0000
Message-ID: <410677.c2966569727@nixpkgs.nixlore.dev>
In-Reply-To: <410677@nixpkgs.nixlore.dev>
References: <410677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410677#issuecomment-2966569727
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around it for now by putting this in your overlay:

```nix
lutris.override {
  extraLibraries =
    pkgs: with pkgs; [
      libadwaita
      gtk4
    ];
}
```
