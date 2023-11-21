From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-footnote: init 0.1.1
Date: Tue, 21 Nov 2023 07:17:50 +0000
Message-ID: <268866.rc1400118488@nixpkgs.nixlore.dev>
In-Reply-To: <268866.patch.b16e02b405d6@nixpkgs.nixlore.dev>
References: <268866@nixpkgs.nixlore.dev> <268866.patch.b16e02b405d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268866#discussion_r1400118488
X-GitHub-Login: MikaelFangel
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

If the program results in a binary that is expected to be run you should include the meta tag `mainProgram`.
