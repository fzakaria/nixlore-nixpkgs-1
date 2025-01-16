From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 16 Jan 2025 08:19:16 +0000
Message-ID: <366194.rc1917932720@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900815950@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900815950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1917932720
X-GitHub-Login: autra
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

There's a tradeoff between multiple outputs and complexity for the user (because the more output, the more implementation details you as a user need to know in order to use this derivation). I'm all in favor of having a separate output/derivation for data, but for these scripts, I tend to think it's a bit overkill. It's also not consistent with how the rest of nixpkgs is done AFAIK.

Also:

> They are just much less frequently needed compared to the actual map style in the out output, being used only when inserting data into the database for the first time and maybe for updating the database.

In my opinion, as packagers, we shouldn't evaluate the need on the frequency of execution count, but rather whether or not the user will ever need it. If the user (the person using the package) is going to use it only once, then it is 100% of the time needed, from the packager standpoint.
