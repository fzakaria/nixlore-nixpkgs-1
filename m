From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Mon, 15 Apr 2024 16:10:10 +0000
Message-ID: <295283.rc1566041198@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.abd17828ed64@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.abd17828ed64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566041198
X-GitHub-Login: SuperSandro2000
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

It seems like this map is very similar for every plugin except that not all support all platforms. Maybe the presence of an a download url could be enough to map this automatically?
