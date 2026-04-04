From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Greetd PAM service does not include/substack login PAM service
Date: Sat, 04 Apr 2026 17:04:25 +0000
Message-ID: <357201.c4187419856@nixpkgs.nixlore.dev>
In-Reply-To: <357201@nixpkgs.nixlore.dev>
References: <357201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357201#issuecomment-4187419856
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.greetd` still appears to individually configure `security.pam.services.greetd`:
https://github.com/NixOS/nixpkgs/blob/1becf8c7647ca0dce80d49484d3d479d548337e3/nixos/modules/services/display-managers/greetd.nix#L78-L82

For comparison, `services.displayManager.sddm` simply passes everything through to `login`, like gdm or lightdm quoted above:
https://github.com/NixOS/nixpkgs/blob/1becf8c7647ca0dce80d49484d3d479d548337e3/nixos/modules/services/display-managers/sddm.nix#L370-L376

I set the following also for greetd:
```nix
  security.pam.services.greetd.text = ''
    auth      substack      login
    account   include       login
    password  substack      login
    session   include       login
  '';
```

This appears to automatically unlock KWallet / KDE Secret Service on login (I don't get prompted for the password again).

Also for comparison, `services.desktopManager.plasma6` has a more complex configuration:
https://github.com/NixOS/nixpkgs/blob/1becf8c7647ca0dce80d49484d3d479d548337e3/nixos/modules/services/desktop-managers/plasma6.nix#L323-L347
