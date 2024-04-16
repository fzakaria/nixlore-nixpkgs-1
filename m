From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Tue, 16 Apr 2024 07:28:04 +0000
Message-ID: <295283.rc1566855928@nixpkgs.nixlore.dev>
In-Reply-To: <295283.rc1566041198@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.rc1566041198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566855928
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/plugins/xml-report/default.nix b/pkgs/development/tools/gauge/plugins/xml-report/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +makeGaugePlugin {
> +  name = "xml-report";
> +  data = lib.importJSON ./data.json;
> +
> +  repo = "getgauge/xml-report";
> +  releasePrefix = "xml-report-";
> +  systemMap = {

This map is mostly used by the updater script, but I think I could move the mapping into the makeGaugePlugin function and derive the information from meta.platforms
