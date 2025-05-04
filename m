From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 18:41:21 +0000
Message-ID: <403993.rc2072681670@nixpkgs.nixlore.dev>
In-Reply-To: <403993.rc2072679868@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev> <403993.rc2072679868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#discussion_r2072681670
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/update.sh b/pkgs/by-name/zo/zoom-us/update.sh
> @@ -3,4 +3,32 @@
> [...]
> +hash_x86_64_darwin=$(nix hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "https://zoom.us/client/${version_x86_64_darwin}/zoomusInstallerFull.pkg"))
> +hash_x86_64_linux=$(nix hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "https://zoom.us/client/${version_x86_64_linux}/zoom_x86_64.pkg.tar.xz"))
> +
> +echo >&2 "=== Updating package.nix ..."
> +# update-source-version expects to be at the root of nixpkgs
> +(cd "$nixpkgs" && update-source-version zoom-us "$version_aarch64_darwin" $hash_aarch64_darwin --system=aarch64-darwin --version-key=versions.aarch64-darwin)
> +(cd "$nixpkgs" && update-source-version zoom-us "$version_x86_64_darwin" $hash_x86_64_darwin --system=x86_64-darwin --version-key=versions.x86_64-darwin)
> +(cd "$nixpkgs" && update-source-version zoom-us "$version_x86_64_linux" $hash_x86_64_linux --system=x86_64-linux --version-key=versions.x86_64-linux)

@booxter I have to apologize!  I was sure I had tested the update script for each commit of my pull request, but apparently, I haven't: my FHS workaround for zoom broke the update script for `x86_64-linux` and the darwin removal commit then inadvertently fixed it.  So with reverting that commit, the broken update script is reinstated.

And your previous commit fixed it as well!

To keep git history traceable, I now suggest you put a second commit on top of the current reversal commit, that second commit just adding the missing parameter to the update script (as shown in the review diff here).  Then everything should be alright.  Thanks for your efforts, and sorry again for causing that breakage.
