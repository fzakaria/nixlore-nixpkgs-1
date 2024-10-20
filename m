From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3
Date: Sun, 20 Oct 2024 08:09:44 +0000
Message-ID: <349012.c2424719649@nixpkgs.nixlore.dev>
In-Reply-To: <349012@nixpkgs.nixlore.dev>
References: <349012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349012#issuecomment-2424719649
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@foolnotion Thanks for this! An overlay would do as well:

```nix
nixpkgs.overlays = [
  (final: prev: {
    openvpn3 = prev.openvpn3.overrideAttrs (old: {
      patches = (old.patches or []) ++ [
        ./fix-tests.patch # point to wherever you have this file, or use something like `fetchpatch`
     });
  });
];
