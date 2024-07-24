From: "StellarSt0rm" <StellarSt0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Wed, 24 Jul 2024 01:27:47 +0000
Message-ID: <317282.c2246681741@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2246681741
X-GitHub-Login: StellarSt0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having this issue too (NixOS 24.05), and i tried enabling 'uinput' with:
`hardware.uinput.enable = true;`

I basically [searched](https://search.nixos.org/options?query=uinput) if there *was* a uinput service, and tired enabling it.

And it worked! This is my Kanata config (including the fix):
```
hardware.uinput.enable = true;
services.kanata = {
  enable = true; # Disabled because of errors
  
  keyboards.default.config = ''
    ;; Map RCtrl to Menu key
    (defsrc
      rctrl
    )

   (deflayer base
      menu
    )
  '';
};
```

I then 'sudo nixos-rebuild test` and it works fine!

@jian-lin, im guessing there's a way to apply this fix in the services.kanata, somehow?
