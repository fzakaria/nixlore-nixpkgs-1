From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-english-wordnet: init at 2022
Date: Tue, 07 Nov 2023 00:01:50 +0000
Message-ID: <265692.rc1384187455@nixpkgs.nixlore.dev>
In-Reply-To: <265692.rc1383885759@nixpkgs.nixlore.dev>
References: <265692@nixpkgs.nixlore.dev> <265692.rc1383885759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265692#discussion_r1384187455
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-english-wordnet/package.nix b/pkgs/by-name/op/open-english-wordnet/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  }) {
> +    # Upstream commit bumping the version number, accidentally ommited from the tagged release
> +    "bc07902f8995b62c70f01a282b23f40f30630540" = "sha256-1e4MG/k86g3OFUhiShCCbNXnvDKrYFr1KlGVsGl++KI=";
> +    # PR #982, “merge.py: Make result independent of filesystem order”
> +    "6da46a48dd76a48ad9ff563e6c807b8271fc83cd" = "sha256-QkkJH7NVGy/IbeSWkotU80IGF4esz0b8mIL9soHdQtQ=";
> +  };
> +
> +  # TODO(nicoo): make compression optional?

All the applications I know of, that can consume an XML-format lexicon (rather than the RDF or WNDB representations) will accept it compressed, presumably because the uncompressed 100 MiB lexicon is a touch unwieldy and slower to load from disk.

That's why I went with only providing the gzip'd version so far, and I guess we'll see whether drvs using oewn end up needing the ability to get it uncompressed.
