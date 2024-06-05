From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.opentelemetry: fix version
Date: Wed, 05 Jun 2024 01:47:05 +0000
Message-ID: <316957.rc1626819392@nixpkgs.nixlore.dev>
In-Reply-To: <316957.rc1624889200@nixpkgs.nixlore.dev>
References: <316957@nixpkgs.nixlore.dev> <316957.rc1624889200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316957#discussion_r1626819392
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix
> @@ -13,7 +14,7 @@
>  buildPythonPackage {
>    inherit (opentelemetry-api) src;
>    pname = "opentelemetry-exporter-prometheus";
> -  version = "0.44b0";
> +  version = opentelemetry-instrumentation.version;

Thanks for the insight!
I've already set up the updateScript to update both at the same time. ref. https://github.com/NixOS/nixpkgs/commit/32da45d943575e585c4a03b1d2b9039745c5c545
