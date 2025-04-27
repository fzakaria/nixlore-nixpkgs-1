From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: init at 1.22.1
Date: Sun, 27 Apr 2025 12:27:00 +0000
Message-ID: <402203.rc2062614890@nixpkgs.nixlore.dev>
In-Reply-To: <402203.patch.3d79a4a1e26e@nixpkgs.nixlore.dev>
References: <402203@nixpkgs.nixlore.dev> <402203.patch.3d79a4a1e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402203#discussion_r2062614890
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      rm electron-dist/libvulkan.so.1
> +      cp '${lib.getLib vulkan-loader}/lib/libvulkan.so.1' electron-dist
> +    ''
> +    + ''
> +      npm run electron:pack
> +
> +      ./node_modules/.bin/electron-builder \

As I understand, `npm exec` allows falling back to installing packages that are not explicitly listed in `package.json`.
Therefore, directly calling `./node_modules/.bin/` would make it easier to detect early if an upstream change removes the dependency.

When I grepped through the repository, I noticed that both patterns were used.
However, I wasn't confident about which one was more strongly recommended.
If `npm exec` is currently the preferred approach, I’m happy to update it.
What do you think?
