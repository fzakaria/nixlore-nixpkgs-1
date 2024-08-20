From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Tue, 20 Aug 2024 07:41:17 +0000
Message-ID: <325220.c2298182915@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2298182915
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matusf, I don't think it's really possible for kicad and kikit to run on different versions of Python. Yes, it's true that the kikit cli application (pkgs/by-name/ki/kikit/package.nix) could run on a different version of python than kicad, but the kicad addon (pkgs/applications/science/electronics/kicad/addons/kikit.nix) needs to be able to run in the same python process as kikit itself (see how [we build the shared `pythonPath` for kicad](https://github.com/nixos/nixpkgs/blob/9cfec1f881970767c83a74173796b993bb16d2cd/pkgs/applications/science/electronics/kicad/default.nix#L182-L183)).

Rather than downgrade kicad to Python 3.11, I think it would be best to push @wegank's work in https://github.com/NixOS/nixpkgs/pull/326142 over the finish line. I believe it's very close to being in a mergeable state.
