From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/remove-old-aliases: handle more complex cases
Date: Sun, 12 Oct 2025 00:55:09 +0000
Message-ID: <414664.rc2423243802@nixpkgs.nixlore.dev>
In-Reply-To: <414664.patch.2e704a4fc52e@nixpkgs.nixlore.dev>
References: <414664@nixpkgs.nixlore.dev> <414664.patch.2e704a4fc52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414664#discussion_r2423243802
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/remove-old-aliases.py b/maintainers/scripts/remove-old-aliases.py
> @@ -69,19 +70,29 @@ def get_date_lists(
> [...]
> -        elif "throw" in line:
> +            date_too_complex_list.append(f"{lineno:>5} {line}")
> +        elif "= with " in line:
> +            date_too_complex_list.append(f"{lineno:>5} {line}")
> +        elif "lib.warnOnInstantiate" in line:
> +            date_too_complex_list.append(f"{lineno:>5} {line}")
> +        elif '"' in line:
> +            date_too_complex_list.append(f"{lineno:>5} {line}")

What is this supposed to be doing? It has the effect of marking all throws (among other things) as too complex, which I'm sure wasn't your intent.
