From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: 1.18.0 -> 1.20.0
Date: Tue, 30 Apr 2024 19:54:26 +0000
Message-ID: <308079.rc1585455683@nixpkgs.nixlore.dev>
In-Reply-To: <308079.patch.9ca7f5396657@nixpkgs.nixlore.dev>
References: <308079@nixpkgs.nixlore.dev> <308079.patch.9ca7f5396657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308079#discussion_r1585455683
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  v4_5_7 = fetchurl {
> +    url = "https://storage.googleapis.com/simon-public-euw3/assets/sqlcipher/v4_5_7.c";
> +    sha512 = "11bb454d761b994f7e44f35dabd3fc8ac3b40499d6fdc29d58a38fb9b4dcdd6eb14ff3978ceb7c6f3bd5eee4a5abeec5f0453b944268f9aaf942b0366df1e73d";
> +  };
> +  v4_5_6 = fetchurl {
> +    url = "https://storage.googleapis.com/simon-public-euw3/assets/sqlcipher/v4_5_6.c";
> +    sha512 = "939ae692239adc0581211a37ed9ffa8b37c8f771c830977ecb06dc6accc4c3db767ce6abeaf91133815e2ae837785affa92f4c95b2e68cb6d563bd761f3e0cb1";
> +  };

Those could possibly refactored into somethings like
```nix
mapAttrs (version: sha512: fetchurl {
  url = "https://storage.googleapis.com/simon-public-euw3/assets/sqlcipher/${version}.c";
  inherit sha512;
}) {
  v4_5_7 = "...";
  v4_5_6 = "...";
}
```

Not sure it's worth doing in this case, so this is really up to you
