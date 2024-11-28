From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:04:45 +0000
Message-ID: <341095.rc1862718047@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.3a423079db07@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.3a423079db07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862718047
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/depotdownloader_2_5_0/default.nix b/pkgs/build-support/fetchsteam/depotdownloader_2_5_0/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "DepotDownloader";
> +    rev = "DepotDownloader_${version}";
> +    sha256 = "Kgi0u+H5BIAhrjk9e+8H1h0p5Edm3+2twYBPY3JQGps=";
> +  };
> +
> +  projectFile = "DepotDownloader.sln";
> +  nugetDeps = ./deps.nix;
> +

```suggestion

  postFixup = ''
    makeBinaryWrapper $out/bin/DepotDownloader \
      --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
  '';

```
This could help us avoid setting it in the fetcher
