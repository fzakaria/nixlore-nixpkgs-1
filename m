From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.writers: update `writeNginxConfig` and add `writeProcessComposeConfig`
Date: Wed, 04 Jun 2025 01:07:28 +0000
Message-ID: <411275.rc2125222521@nixpkgs.nixlore.dev>
In-Reply-To: <411275.patch.0f9ca74796e3@nixpkgs.nixlore.dev>
References: <411275@nixpkgs.nixlore.dev> <411275.patch.0f9ca74796e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411275#discussion_r2125222521
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -1088,28 +1087,62 @@ rec {
> [...]
> +        text = builtins.toJSON value;
> +        nativeBuildInputs = with pkgs; [
> +          jq
> +          process-compose
> +        ];
> +      } # sh
> +      ''
> +        jq . < "$textPath" > "$out"

I'd probably just use the YAML writer in Nixpkgs here (I don't have the attribute name offhand unfortunately).
