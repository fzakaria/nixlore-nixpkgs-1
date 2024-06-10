From: "Avi-D-coder" <Avi-D-coder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.4.287 -> 1.5.634
Date: Mon, 10 Jun 2024 23:14:10 +0000
Message-ID: <298758.c2159461883@nixpkgs.nixlore.dev>
In-Reply-To: <298758@nixpkgs.nixlore.dev>
References: <298758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298758#issuecomment-2159461883
X-GitHub-Login: Avi-D-coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone should check this but I don't believe `"-D bundled-rnnoise=OFF"` is followed by mumble with this version. This means rnnoise should no longer be a dependency, since mumble has vendored there own incompatible version.

https://github.com/mumble-voip/mumble/blob/master/CMakeLists.txt

See https://github.com/mumble-voip/mumble/issues/6395
https://github.com/mumble-voip/mumble/commit/84f759d99d6d6fb55f73be55859d953f7580e02d

https://github.com/NixOS/nixpkgs/blob/60535327cfee93c99da29a7dbdebcc704b6934f3/pkgs/applications/networking/mumble/default.nix#L64
