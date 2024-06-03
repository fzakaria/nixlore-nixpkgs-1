From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 18:17:48 +0000
Message-ID: <316647.rc1624872242@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1624868301@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1624868301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624872242
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    downloadPage = "https://protege.stanford.edu/software.php#desktop-protege";
> +    description = "A free and open-source OWL 2 ontology editor";
> +    longDescription = ''
> +      Protégé Desktop is a feature rich ontology editing environment with full support for the OWL 2 Web Ontology Language, and direct in-memory connections to description logic reasoners.
> +    '';
> +    maintainers = with lib.maintainers; [ nessdoor ];
> +    license = with lib.licenses; [ bsd2 ];
> +    # TODO Protege is able to run on Darwin as well, but I (@nessdoor) had no

> Given that, I would suggest to set platforms to `unix` and `broken = stdenv.isDarwin`.

Further more, we can use `platforms.unix`, and see what ofborg's CI says. If it will fail on Darwin, we can set `meta.broken` and even quote in a comment an excerpt from the error we got from there, so Darwin users who will want to unbreak it will have a clue what they have to tackle with.
