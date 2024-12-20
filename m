From: "StellarSt0rm" <StellarSt0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Fri, 20 Dec 2024 16:58:38 +0000
Message-ID: <317282.c2557387178@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2557387178
X-GitHub-Login: StellarSt0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if i forgot to mention, but if i did, i did get it to work temporarily by explicitly enabling uinput before kanata:
```
# Kanata configuration
hardware.uinput.enable = true; # Needed for Kanata to work!
services.kanata = {
  enable = true;
  
  keyboards.default.config = [ ... ]
};
```

EDIT: I commented this because i got a notification that this issue is still open, and saw that i forgot to clarify if i managed to get anything to work, but this fix does seem to work.
