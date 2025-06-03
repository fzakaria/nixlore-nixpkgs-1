From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpcleaner: init at 2.0.5-unstable-2025-04-25
Date: Tue, 03 Jun 2025 07:08:24 +0000
Message-ID: <406968.rc2122922102@nixpkgs.nixlore.dev>
In-Reply-To: <406968.patch.6bacd9dad549@nixpkgs.nixlore.dev>
References: <406968@nixpkgs.nixlore.dev> <406968.patch.6bacd9dad549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406968#discussion_r2122922102
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpcleaner/package.nix b/pkgs/by-name/wp/wpcleaner/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    rev = "7fd357cf26349658183517658139870dd45eaedc";
> +    hash = "sha256-iaAP/5Z+ghvMAn4ke7lhRqKov/3jXr0LMwbPDZ052j0=";
> +  };
> +
> +  wpcleanerJar = "$out/share/wpcleaner/WikipediaCleaner.jar";
> +  clientScript = "$out/bin/wpcleaner";
> +  botScript = "$out/bin/wpcleaner-bot";
> +  runTaskScript = "$out/bin/wpcleaner-run-task";

Perhaps it would be a good idea to move out those attributes in a `let/in` statement? So we can clearly identify what are the attributes belonging to `stdenv.mkDerivation` and the rest.
