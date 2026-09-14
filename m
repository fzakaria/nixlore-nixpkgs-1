From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<pkg>.overridePythonAttrs { .. }` does not support `.override`
Date: Mon, 14 Sep 2026 04:57:23 +0000
Message-ID: <370936.c5659227575@nixpkgs.nixlore.dev>
In-Reply-To: <370936@nixpkgs.nixlore.dev>
References: <370936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370936#issuecomment-5659227575
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears `pythonPackagesExtensions` has this issue. You can work around it following this pattern: https://github.com/NixOS/nixpkgs/issues/26487#issuecomment-307363295. The [wiki](https://wiki.nixos.org/wiki/Overlays#Python_Packages_Overlay) appears to also point to that pattern.

Roughly: override both `python3` adding your `overrideAttr`'d package and override `python3Packages` to point at the overridden `python3`
