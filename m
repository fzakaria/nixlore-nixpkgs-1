From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Mon, 11 Nov 2024 09:02:00 +0000
Message-ID: <332703.c2467592765@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2467592765
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me:
```
(ventoy-full.override {
      defaultGuiType = "gtk3";
      withGtk3 = true;
})
```

If I only do this:
```
(ventoy-full.override {
      defaultGuiType = "gtk3";
})
```

Then I get the following error:
```
       error: assertion '((defaultGuiType == "gtk3") -> withGtk3)' failed

       at /nix/store/a41pwzpr2zqqc7djgrlc5w1vg504dwqa-nixos-24.05/nixos/pkgs/by-name/ve/ventoy/package.nix:37:1:

           36| assert lib.elem defaultGuiType [ "" "gtk3" "qt5" ];
           37| assert defaultGuiType == "gtk3" -> withGtk3;
             | ^
           38| assert defaultGuiType == "qt5" -> withQt5;
```

Does this mean that we always need to set both variables?
