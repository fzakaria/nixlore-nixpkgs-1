From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtwayland 5.15.14
Date: Mon, 15 Jul 2024 16:02:38 +0000
Message-ID: <327403.c2228859212@nixpkgs.nixlore.dev>
In-Reply-To: <327403@nixpkgs.nixlore.dev>
References: <327403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327403#issuecomment-2228859212
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Shouldn't you be running into an error about your platform `*-darwin` not being marked supported by `qt5.qtwayland`?)

Your issue is:
```
error: builder for '/nix/store/plnyry7c34inljgngnnlv2spw08s5a0b-qtwayland-5.15.14.drv' failed with exit code 2;
[...]
error: 1 dependencies of derivation '/nix/store/z3g3j6la9gn69gjacc061caxp2m4dals-urh-2.9.6.drv' failed to build
```

#322265 added dependency on `qt5.qtwayland` without limiting it to Linux. Opened #327406 to make it a Linux-only dependency.
