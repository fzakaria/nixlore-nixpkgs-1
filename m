From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Mon, 06 May 2024 12:48:44 +0000
Message-ID: <309130.rc1590969500@nixpkgs.nixlore.dev>
In-Reply-To: <309130.r2040703275@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.r2040703275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1590969500
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +      url = "https://curl.se/download/curl-7.47.0.tar.lzma";
> +      sha256 = "sha256-XlZk1nJbSmiQp7jMSE2QRCY4C9w2us8BgosBSzlD4dE=";
> +    };
> +    configureFlags = previous.configureFlags ++ [
> +      "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt"
> +      "--with-ssl=${lib.getLib finalAttrs.openssl_1_0_1}"
> +    ];
> +  });

```suggestion
  curl_7_47 =
    (curl.override {
      gnutlsSupport = true;
      gssSupport = false;
      http2Support = false;
      opensslSupport = false; # suppresses flags unsupported by curl 7.47.0
      pslSupport = false;
      scpSupport = false;
    }).overrideAttrs
      (previous: {
        version = "7.47.0";
        src = fetchzip {
          url = "https://curl.se/download/curl-7.47.0.tar.lzma";
          sha256 = "sha256-XlZk1nJbSmiQp7jMSE2QRCY4C9w2us8BgosBSzlD4dE=";
        };
        configureFlags = previous.configureFlags ++ [
          "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt"
          "--with-ssl=${lib.getLib finalAttrs.openssl_1_0_1}"
        ];
      });
```
