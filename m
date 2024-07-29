From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix path to smartctl
Date: Mon, 29 Jul 2024 12:47:39 +0000
Message-ID: <330359.rc1695152639@nixpkgs.nixlore.dev>
In-Reply-To: <330359.patch.d337e3f2f607@nixpkgs.nixlore.dev>
References: <330359@nixpkgs.nixlore.dev> <330359.patch.d337e3f2f607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330359#discussion_r1695152639
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix b/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix
> @@ -17,6 +18,13 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-WUB2FgBl4Tybz7T0yvcSYIlG75NEhXpn1F0yuB9F21g=";
>  
> +  postPatch = ''
> +    for f in main.go README.md; do
> +      substituteInPlace $f \
> +        --replace-fail /usr/sbin/smartctl ${lib.getBin smartmontools}/bin/smartctl

`smartmontools.meta.mainProgram` is already smartctl, we could just use `lib.getExe smartmontools` here.
