From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.opentelemetry: fix version
Date: Mon, 03 Jun 2024 18:37:35 +0000
Message-ID: <316957.rc1624891522@nixpkgs.nixlore.dev>
In-Reply-To: <316957.rc1624889200@nixpkgs.nixlore.dev>
References: <316957@nixpkgs.nixlore.dev> <316957.rc1624889200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316957#discussion_r1624891522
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

Oh I see now that you're saying these are different for some reason.

Can you instead add a comment explaining this surprising effect to each location so that someone like me doesn't come and "fix" it?
