From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-footnote: init 0.1.1
Date: Tue, 21 Nov 2023 08:31:35 +0000
Message-ID: <268866.rc1400194086@nixpkgs.nixlore.dev>
In-Reply-To: <268866.rc1400118488@nixpkgs.nixlore.dev>
References: <268866@nixpkgs.nixlore.dev> <268866.rc1400118488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268866#discussion_r1400194086
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-footnote/default.nix b/pkgs/tools/text/mdbook-footnote/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  meta = with lib; {
> +    description =
> +      "A preprocessor for mdbook to support the inclusion of automatically numbered footnotes.";
> +    homepage = "https://github.com/daviddrysdale/mdbook-footnote";
> +    license = [ licenses.asl20 ];
> +    maintainers = with maintainers; [ brianmcgillion ];

It is a preprocessor plugin, that is registered in the `book.toml` and called during a run of `mdbook`, for your documentation project
