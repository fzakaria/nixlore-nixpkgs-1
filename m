From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lagrange: 1.17.0 -> 1.17.2
Date: Sun, 29 Oct 2023 11:29:19 +0000
Message-ID: <264097.c1784075029@nixpkgs.nixlore.dev>
In-Reply-To: <264097@nixpkgs.nixlore.dev>
References: <264097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264097#issuecomment-1784075029
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:510:27: error: implicit declaration of function 'SDL_GetKeyboardState' is invali>
    const uint8_t *keys = SDL_GetKeyboardState(&numKeys);
                          ^
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:510:27: note: did you mean 'SDL_GetModState'?
/nix/store/hfl8qhmsfc2xlwnr3fwh7dlxppfhi8pk-sealcurses-unstable-2023-02-06/include/sealcurses/SDL_keyboard.h:170:12: note: 'SDL_GetModStat>
SDL_Keymod SDL_GetModState(void);
           ^
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:510:20: warning: incompatible integer to pointer conversion initializing 'const >
    const uint8_t *keys = SDL_GetKeyboardState(&numKeys);
                   ^      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:511:26: error: implicit declaration of function 'SDL_GetScancodeFromKey' is inva>
    const int scancode = SDL_GetScancodeFromKey(binding->key);
                         ^
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:512:40: error: use of undeclared identifier 'SDL_SCANCODE_RALT'
    const int scancode2 = (scancode == SDL_SCANCODE_RALT ? SDL_SCANCODE_LALT :
                                       ^
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:513:40: error: use of undeclared identifier 'SDL_SCANCODE_LALT'
                           scancode == SDL_SCANCODE_LALT ? SDL_SCANCODE_RALT : scancode);
                                       ^
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:513:60: error: use of undeclared identifier 'SDL_SCANCODE_RALT'
                           scancode == SDL_SCANCODE_LALT ? SDL_SCANCODE_RALT : scancode);
                                                           ^
/tmp/nix-build-lagrange-1.17.2.drv-1/source/src/ui/keys.c:512:60: error: use of undeclared identifier 'SDL_SCANCODE_LALT'
    const int scancode2 = (scancode == SDL_SCANCODE_RALT ? SDL_SCANCODE_LALT :
                                                           ^
1 warning and 6 errors generated.
```
@skyjake Could you please look at it? I guess `SDL_scancode.h` (provides SDL_SCANCODE_LALT and SDL_SCANCODE_RALT) include missed. Just in case: SDL2 2.28.3.
