From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent override mechanisms
Date: Wed, 03 Aug 2022 17:32:37 +0000
Message-ID: <295046.c1988795215@nixpkgs.nixlore.dev>
In-Reply-To: <295046@nixpkgs.nixlore.dev>
References: <295046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295046#issuecomment-1988795215
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**All** override mechanism can be replaced by the update operator `//`, if we were to move `stdenv.mkDerivation` to be applied after the fix-point of Nixpkgs.

Making override would be easy within Nixpkgs or within an overlay. On the other hand, these functions would still be required for everybody who want to externally extend Nixpkgs. In which case, it might be preferable to highly recommend overlays as the only mean of extending Nixpkgs with custom packages, rather than extending Nixpkgs externally.

See also https://github.com/NixOS/rfcs/pull/3
