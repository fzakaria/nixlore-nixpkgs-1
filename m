From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 13:23:33 +0000
Message-ID: <309130.rc1611693871@nixpkgs.nixlore.dev>
In-Reply-To: <309130@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1611693871
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +          url = "https://curl.se/download/curl-7.47.0.tar.lzma";
> +          sha256 = "sha256-XlZk1nJbSmiQp7jMSE2QRCY4C9w2us8BgosBSzlD4dE=";
> +        };
> +        configureFlags = previous.configureFlags ++ [
> +          "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt"
> +          "--with-ssl=${lib.getLib finalAttrs.openssl_1_0_1}"
> +        ];
> +      });

Put these in a `let ... in` block so they don't pollute the derivation attrs.
