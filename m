From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.opentelemetry: fix version
Date: Tue, 04 Jun 2024 13:33:59 +0000
Message-ID: <316957.rc1626021854@nixpkgs.nixlore.dev>
In-Reply-To: <316957.rc1624889200@nixpkgs.nixlore.dev>
References: <316957@nixpkgs.nixlore.dev> <316957.rc1624889200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316957#discussion_r1626021854
X-GitHub-Login: de11n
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

Noting that with this change, upgrading these modules might require an upgrade of `upentelemetry-instrumentation` so that the versions in the source match. I don't love that, but perhaps it's ok as long as the comment makes that nuance clear.
