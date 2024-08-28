From: "Turmaxx" <Turmaxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Emudeck
Date: Wed, 28 Aug 2024 06:19:23 +0000
Message-ID: <282130.c2314409394@nixpkgs.nixlore.dev>
In-Reply-To: <282130@nixpkgs.nixlore.dev>
References: <282130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282130#issuecomment-2314409394
X-GitHub-Login: Turmaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dragoonDorise 

Glad you are here and got the time to check this issue out.

We are looking for a nix solution to add to the nixpkgs repository instead of the AppImage. I checked out the AppImage in the EmuDeck repository and I don't think it will be able to detect already existing emulator that were installed before hand on the system.

What I mean when I say the **nix** way of doing things is basically the same way that [RetroArch](https://nixos.wiki/wiki/RetroArch) was implemented. The emulators already exist in the nixpkgs repoistory they are just wrapped under the application, basically packaging them together. 

I am not sure if you are familiar with nix but reproducibility and declarative code is two of its key aspects and the code below with can be found in the link that I've provided above.

```nix
environment.systemPackages = with pkgs; [
  (retroarch.override {
    cores = with libretro; [
      genesis-plus-gx
      snes9x
      beetle-psx-hw
    ];
  })
];
```
In the code above mix just wrapped RetroArch with emulators and packages them together, then when you start RetroArch the emulators are there.

The reason I make the comparison of EmuDeck with RetroArch is they have tix bits of similarities in the way they function.

Also great work on EmuDeck @dragoonDorise, seems like a great app.
