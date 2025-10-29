From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Wed, 29 Oct 2025 00:12:41 +0000
Message-ID: <399610.rc2471407806@nixpkgs.nixlore.dev>
In-Reply-To: <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2471407806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/update.rb b/pkgs/by-name/z-/z-library-desktop/update.rb
> @@ -0,0 +1,79 @@
> [...]
> +current_homepage = n 'meta.homepage'
> +nix = File.read nix_file
> +
> +wikipedia = Nokogiri::HTML Net::HTTP.get URI 'https://en.wikipedia.org/wiki/Z-Library'
> +url = wikipedia.at_css('.infobox th.infobox-label:contains("URL") + td.infobox-data a[href^="https://"]')&.[] 'href'
> +abort 'Could not find Z-Library URL on Wikipedia page.' unless url
> +abort "Could not update homepage #{current_homepage} -> #{url}" unless nix.sub! current_homepage, url
> +log "Z-Library URL: #{url}"

Why do we parse the wikipedia page here? Can we just hardcode the website?
