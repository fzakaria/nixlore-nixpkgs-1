From: "gregoryholder" <gregoryholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimageTools.wrapType2: make overrideable
Date: Thu, 03 Oct 2024 09:21:28 +0000
Message-ID: <345717.c2390930700@nixpkgs.nixlore.dev>
In-Reply-To: <345717@nixpkgs.nixlore.dev>
References: <345717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345717#issuecomment-2390930700
X-GitHub-Login: gregoryholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this was exactly what I was looking for !

For the full story (and for future reference), I had added the "esp32" board manager in the Arduino IDE, but it didn't work as it required python with pyserial. With your workaround I now have:
```nix
let
arduino-ide_with_pyserial = with pkgs; arduino-ide.override {
    appimageTools = appimageTools // {
      wrapType2 =
        args:
        appimageTools.wrapType2 (args // { extraPkgs = pkgs: args.extraPkgs pkgs ++ [ 
          (pkgs.python3.withPackages (m: [m.pyserial])) 
        ]; 
      });
    };
  };
```

P.S Thanks to @MrQubo who recommended I make an issue, but then beat me to it
