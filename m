From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 18:13:45 +0000
Message-ID: <316647.rc1624868301@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624868301
X-GitHub-Login: AndersonTorres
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

Given that, I would suggest to set platforms to `unix` and `broken = stdenv.isDarwin`.
