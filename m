From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Mon, 06 Jan 2025 13:13:54 +0000
Message-ID: <366194.rc1904136666@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900815950@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900815950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1904136666
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +      --replace-fail \
> +        '#!/usr/bin/env python3' \
> +        '#!${lib.getExe generate_env}'
> +  '';
> +
> +  outputs = [
> +    "out"
> +    "sql"

They are just much less frequently needed compared to the actual map style in the `out` output, being used only when inserting data into the database for the first time and maybe for updating the database. Since I already had multiple other outputs (`out` for the actual style, `get_external_data` for the `get_external_data.py` script, `get-fonts` for the `get-fonts.sh` script, `fonts` for the fonts themselves), I thought to myself, why not put these files into their own output too? That way if you for some reason only insert the data into the database from one machine, while the rendering happens on a different machine, you don't need to also download the map style with all the symbols and pattern images. I admit this is a very niche use-case and the amount of data saved is only like 10MB.

Should I remove these outputs and put the files into the `out` output?
