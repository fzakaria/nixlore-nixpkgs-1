From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Thu, 15 Feb 2024 15:10:49 +0000
Message-ID: <285505.c1946290793@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1946290793
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs` happens to be part of the `<pkg>.override` interface, which is a common anti-pattern that makes it difficult to override the pakage.

The purpose of such `pkgs` in the current expression is to access `pkgs.xrootd` instead of `pythonPackages.xrootd`. In this case, it seems to be a common practice to just name the argument `xrootd`, and specify `{ inherit (pkgs) xrootd; }` for `callPackage`. Just opened #289072 to fix it.
