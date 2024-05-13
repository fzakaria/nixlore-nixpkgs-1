From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.metaphlan: init at 4.1.0
Date: Mon, 13 May 2024 21:24:58 +0000
Message-ID: <311463.rc1599103364@nixpkgs.nixlore.dev>
In-Reply-To: <311463.patch.45dec256b807@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev> <311463.patch.45dec256b807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463#discussion_r1599103364
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan-db/package.nix b/pkgs/by-name/me/metaphlan-db/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Database files for MetaPhlAn";
> +    homepage = "https://github.com/biobakery/MetaPhlAn";
> +    license = licenses.cc0; # These are raw data files not covered under copyright law
> +    maintainers = with maintainers; [ pandapip1 ];
> +    platforms = platforms.all;
> +    hydraPlatforms = []; # Exceeds Hydra's maximum build size

This particular package is a static database that metaphlan requires in order to function. It's quite large (~30GB built), and isn't terribly well compressed, so for as long as the builder has to keep `srcs` in storage, it'll effectively have double the storage use.

As this is insanely huge for a Nix package (enough so that hydra can't support it), I have disabled hydra builds for the database.
