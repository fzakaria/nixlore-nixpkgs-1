From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fooyin
Date: Sun, 06 Oct 2024 22:02:42 +0000
Message-ID: <346953.c2395600967@nixpkgs.nixlore.dev>
In-Reply-To: <346953@nixpkgs.nixlore.dev>
References: <346953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346953#issuecomment-2395600967
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't mind losing WonderSwan support (which is what has the unfree license), you can do this:
```nix
pkgs.fooyin.override {
  libvgm = pkgs.libvgm.override {
    # All emulators except WSWAN_ALL.
    emulators = [
      "32X_PWM_ALL"
      "AY8910_ALL"
      "C140_ALL"
      "C219_ALL"
      "C352_ALL"
      "C6280_ALL"
      "ES5503_ALL"
      "ES5506_ALL"
      "GA20_ALL"
      "GAMEBOY_ALL"
      "K051649_ALL"
      "K053260_ALL"
      "K054539_ALL"
      "MIKEY_ALL"
      "NESAPU_ALL"
      "OKIM6258_ALL"
      "OKIM6295_ALL"
      "POKEY_ALL"
      "QSOUND_ALL"
      "RF5C68_ALL"
      "SAA1099_ALL"
      "SCSP_ALL"
      "SEGAPCM_ALL"
      "SN76496_ALL"
      "UPD7759_ALL"
      "VBOY_VSU_ALL"
      "X1_010_ALL"
      "Y8950_ALL"
      "YM2151_ALL"
      "YM2203_ALL"
      "YM2413_ALL"
      "YM2608_ALL"
      "YM2610_ALL"
      "YM2612_ALL"
      "YM3526_ALL"
      "YM3812_ALL"
      "YMF262_ALL"
      "YMF271_ALL"
      "YMF278B_ALL"
      "YMW258_ALL"
      "YMZ280B_ALL"
    ];
    withAllEmulators = false;
  };
}
```

Having to list all of the emulators isn't ideal (list is from https://github.com/ValleyBell/libvgm/blob/34c368cde98f33c42455fbbfbec07073ba79bf5c/emu/CMakeLists.txt#L98-L142), but it seems to be the only way to exclude an emulator.

If you're not using any emulated formats at all, you can just disable emulation entirely:

```nix
pkgs.fooyin.override {
  libvgm = pkgs.libvgm.override {
    enableEmulation = false;
    enableLibplayer = false; # Depends on emulation.
  };
}
```

This seems to cause `fooyin` to not find `libvgm` at all (the Flatpak version doesn't seem to have `libvgm` anyway).
