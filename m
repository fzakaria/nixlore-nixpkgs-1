From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 13:28:23 +0000
Message-ID: <396271.c2780724453@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780724453
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah but the same goes for the other deps, right? If one of those becomes to new or too old for the deb shipped by the FDM people, it will also fail to build? I get that you don't want it to break in future versions, but isn't that inherent to using third-party binary distributions of software in a source-based, cutting-edge environment?

And one benefit could be disk space: if one has already installed KDE plasma or, for example, an app that uses `qtdeclarative` (which on it's own is 118M for a full installation under `/nix/store/aaa-qtdeclarative-x.y.z/lib`), we don't ship additional copies of the `.so` files for `qtdeclarative` with FDM.

Because in the FDM deb, all vendored `.so` files add up to another *139M*...
