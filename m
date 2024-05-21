From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-jmx-javaagent: init at 0.20.0
Date: Tue, 21 May 2024 08:59:53 +0000
Message-ID: <311908.rc1607925717@nixpkgs.nixlore.dev>
In-Reply-To: <311908.patch.3ea9dd816eaf@nixpkgs.nixlore.dev>
References: <311908@nixpkgs.nixlore.dev> <311908.patch.3ea9dd816eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311908#discussion_r1607925717
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-jmx-javaagent/package.nix b/pkgs/by-name/pr/prometheus-jmx-javaagent/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "jmx-prometheus-javaagent";
> +  version = "0.20.0";
> +
> +  jarName = "jmx_prometheus_javaagent-${version}.jar";

Does this really belong here? Using a let-in or something equivalent sounds better
```suggestion
  jarName = "jmx_prometheus_javaagent-${finalAttrs.version}.jar";
```
