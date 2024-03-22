From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `developmentInputs` derivation attribute
Date: Fri, 22 Mar 2024 08:18:54 +0000
Message-ID: <298084.c2015357783@nixpkgs.nixlore.dev>
In-Reply-To: <298084@nixpkgs.nixlore.dev>
References: <298084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298084#issuecomment-2015357783
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates to https://github.com/NixOS/nix/issues/7501.

The most likely approach would be to rather move all the “build the development shell” logic out of Nix itself and have it be the responsibility of either the derivation or some 3d-party piece of code.
That would allow for something like that indeed – which seems very unlikely as a builtin Nix feature because Nix itself isn't supposed to know about things like `buildInputs` and all, they are just a Nixpkgs convention/encoding.
