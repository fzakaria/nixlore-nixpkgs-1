From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 11:41:47 +0000
Message-ID: <350736.rc1814813455@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814734031@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814734031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814813455
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix b/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix

I viewed this as similar to things like `vimPluginsUpdater` and `nix-update-script`: helpers oriented towards Nixpkgs use but not technically completely coupled to it. I feel the export is a good thing for testing and personally feel like the current name is fine. I think it would be fine to just add a simple `throw` if this is removed since `nixpkgs-*` makes it clear who the target audience is, but I also don’t really care about what the name is and don’t want to be difficult so if you’d like an underscore in front of it I can do that. It seems like currently the underscore prefix is only used in `by-name` for packages starting with a number.
