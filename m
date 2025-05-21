From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wolfram
Date: Wed, 21 May 2025 14:35:08 +0000
Message-ID: <347090.c2898199216@nixpkgs.nixlore.dev>
In-Reply-To: <347090@nixpkgs.nixlore.dev>
References: <347090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347090#issuecomment-2898199216
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure I understand. How does one even install 14.1.0 now? My uni only provides a `Wolfram_14.1.0_LIN.iso` and not a `Mathematica_13.0.1_BNDL_LINUX.sh` anymore since 13.0.1 which contains: 
```
~/Downloads/Wolfram_14.1.0_LIN
» tre
.
└── Unix
    ├── Installer
    │   ├── WolframInstaller
    │   └── TextResources
    │       ├── English
    │       │   ├── Prompt
    │       │   ├── Text
    │       │   ├── Error
    │       │   └── Verbose
    │       └── Greeting.English
    └── Files
        ├── Core.W-LINUX-Standard
        │   ├── contents.tar.xz
        │   └── info
        ├── FunctionInformation.W-LINUX-Standard
        │   ├── contents.tar.xz
        │   └── info
        ├── Paclets.W-LINUX-Standard
        │   ├── contents.tar.xz
        │   └── info
        └── Documentation.W-LINUX-Standard
            ├── contents.tar.xz
            └── info
```

If I just try to use the `WolframInstaller` with the current setup:
`nix-store --query --hash $(nix store add-path ./Unix/Installer/WolframInstaller --name 'Mathematica_14.1.0_BNDL_LINUX.sh')`
```nix
my_mathematica = pkgs.mathematica.override {
    source = pkgs.requireFile {
      name = "Mathematica_14.1.0_BNDL_LINUX.sh";
      sha256 = "1rhar418k9lv9r5yzjprr6pybmnhhpirbl1ryn5rl8jziyrk93s5";
      message = ''
        Your override for Mathematica includes a different src for the installer, and it is missing.
      '';
      hashMode = "recursive";
    };
  };
```

It just doesn't work :( I mean which is really kind of obvious since this is package is made for a completely different script. Help!
