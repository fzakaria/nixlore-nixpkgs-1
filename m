From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Wed, 24 Jul 2024 22:37:42 +0000
Message-ID: <329653.c2249010286@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2249010286
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, okay. Thanks for checking! It appears not even modern SDKs can be mixed. That’s the problem with IOKit. It’s not broken as long as clang is using Libsystem from the same SDK (12.3 in this case), but clang is using the 11.0 SDK (due to [this][1]).

[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/lib/default.nix
