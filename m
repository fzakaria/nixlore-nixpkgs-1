From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-window-wayland: 6108ad3df8e157965a43566fa35cdaf144b1c51b -> unstable-2024-10-08; switch to fetchCargoVendor
Date: Sun, 24 Nov 2024 10:50:35 +0000
Message-ID: <358396.r2456681024@nixpkgs.nixlore.dev>
In-Reply-To: <358396@nixpkgs.nixlore.dev>
References: <358396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358396#pullrequestreview-2456681024
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `buildRustPackage` you don't need to specify `cargoDeps`, as that is for `stdenv.mkDerivation`.

Just set `useFetchCargoVendor = true;` and then set a `cargoHash`. Example: https://github.com/NixOS/nixpkgs/blob/b234fd831af352b0c00a0ffe415601db03d95a9f/pkgs/applications/window-managers/i3/workstyle.nix#L17-L18
