From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-report-converter: init at 0.6.5
Date: Fri, 29 Dec 2023 21:04:26 +0000
Message-ID: <277524.rc1438410299@nixpkgs.nixlore.dev>
In-Reply-To: <277524.rc1438408478@nixpkgs.nixlore.dev>
References: <277524@nixpkgs.nixlore.dev> <277524.rc1438408478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277524#discussion_r1438410299
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tierpod";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-4rAQhZmqYldilCKomBfuyqS0vcUg5yS4nqp84XSjam4=";
> +  };
> +
> +  vendorHash = null;

As far as I can see this doesn't work for this package.
With a broken hash I'm getting this message: `vendor folder exists, please set 'vendorHash = null;' in your expression`. With lib.fakeSha256 I'm getting message: `error: hash '0000000000000000000000000000000000000000000000000000000000000000' does not include a type, nor is the type otherwise known from context`
