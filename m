From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix frontend build on aarch64
Date: Sun, 28 Jan 2024 13:02:59 +0000
Message-ID: <284505.c1913589529@nixpkgs.nixlore.dev>
In-Reply-To: <284505@nixpkgs.nixlore.dev>
References: <284505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284505#issuecomment-1913589529
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be nice but I'm not sure if we have a nice way to handle that. Using precompiled or built from source binaries often relies on a build script specific to each package. `parcel/watcher` is unlikely to be the only one, I see some @swc-project tools in the Grafana dev/build tools.

The VSCode/OpenVSCode servers seem to do something specific for parcel/watcher because they use a more recent version: 
https://github.com/NixOS/nixpkgs/blob/f58fe0f36dbbef39b3f5ec8542a02dece7c9559b/pkgs/servers/openvscode-server/default.nix#L182-L200

Anyway overall we are probably still in a better place with #283330 and this PR fixing the aarch64 build issue. At least we can know patch the frontend code if we need to and we have a better visibility on how the build process works (even if they are some things we would have preferred not seeing :sweat_smile: )
