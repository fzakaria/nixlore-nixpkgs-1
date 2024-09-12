From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 18:54:05 +0000
Message-ID: <331150.c2347017732@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2347017732
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like the correct desktop entry is installed to `$out/share`, which ends up in `~/.local/state/nix/profiles/profile/share/applications`, however the app seems to install a desktop entry to `~/.local/share/applications` at runtime, and this causes issues.

Setting APPIMAGE should partially resolve, in that the correct exe would be used, but according to https://github.com/NixOS/nixpkgs/issues/308324 we should usually leverage the PATH instead of specifying abslute paths into the nix store. See my comment here https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1739912924.

That'd only be a workaround anyway, since the app shouldn't be installing any .desktop file to begin with...

[The docs say](https://nexus-mods.github.io/NexusMods.App/developers/Contributing/#for-package-maintainers) this shouldn't happen when we build using `INSTALLATION_METHOD_PACKAGE_MANAGER`, but has had limited real-world testing so may be broken.

> `INSTALLATION_METHOD_PACKAGE_MANAGER`: This constant will **prevent** the App from generating a `.desktop` file at runtime, and will change the update notification that notifies the user about new versions. If this constant is set, the App will tell the user to update using their package manager.

And the template that we use in `postInstall` does contain the mimetype association for the nxm url handler.
