From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 5.1.11 -> 5.1.13
Date: Sun, 26 Nov 2023 12:08:34 +0000
Message-ID: <269408.c1826766476@nixpkgs.nixlore.dev>
In-Reply-To: <269408@nixpkgs.nixlore.dev>
References: <269408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269408#issuecomment-1826766476
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to break the login test page https://iamapps.belgium.be/tma/?lang=en

firefox still says "eID software not found" and "a recent enough version of the belgian electronic identity card software could not be found"
that notification sends me to a download page which leads to 5.1.11

i've had firefox crash many times trying to test this with the [eid config](https://gitlab.com/evils/nixos-config/-/blob/e15edef65a95ebec0383522d70774d004f3d3077/eid.nix) on NixOS
(hasn't crashed since i removed that config)
(firefox 120.0 on sway 1.8.1 on nixos-unstable from today with linux 6.6.2)
managed to click the wrong thing when firefox started into safe mode so i had to
`settings -> privacy & security -> Security -> Certificates -> security devices... -> load -> browse -> find eid-mw in nix store (build in nixpkgs and readlink) and select lib/pkcs11/beidpkcs11.so -> OK` again
after that it would prompt for the ID request and PIN again

with 5.1.13 it either times out or fails outright but i've not gotten it to work
with 5.1.11 it still fails half the time -_-

damn i hate dealing with CSAM (not least because they called it that and don't explain the name)
