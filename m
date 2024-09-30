From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Mon, 30 Sep 2024 15:02:54 +0000
Message-ID: <344225.rc1781310376@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1779906886@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1779906886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1781310376
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchTarball {
> +    url = "https://www.dbvis.com/product_download/dbvis-${version}/media/dbvis_linux_${underscoreVersion}.tar.gz";
> +    sha256 = "sha256:17kbf444n21jawr55w4lr0l216rdjf4w3cykj04i1h2hqbjswvp8";

`fetchTarball` does not support `hash`. That is why I used `sha256`.
