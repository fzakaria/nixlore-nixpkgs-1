From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Wed, 29 Oct 2025 00:24:54 +0000
Message-ID: <399610.rc2471423003@nixpkgs.nixlore.dev>
In-Reply-To: <399610.rc2471409210@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.rc2471409210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2471423003
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/update.rb b/pkgs/by-name/z-/z-library-desktop/update.rb
> @@ -0,0 +1,79 @@
> [...]
> +
> +version = item.at_css('.za-download-link-title-version')&.text[/\d+\.\d+\.\d+/]
> +abort 'Could not find version number in Linux download link.' unless version
> +log "Version: #{version}"
> +finish 'Version is up to date.' if version == current_version
> +abort "Could not update version: #{current_version} -> #{version}" unless nix.sub! current_version, version
> +
> +download = item.at_css('a.za-download-href-link[href$=".deb"]')&.[] 'href'

If you consider that the page may change, using regex is just as unreliable (if not more) as CSS selectors. They are also less readable and maintainable than CSS selectors in my opinion.
