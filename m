From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Mon, 08 Sep 2025 14:05:51 +0000
Message-ID: <423275.rc2330363416@nixpkgs.nixlore.dev>
In-Reply-To: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2330363416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,105 @@
> [...]
> +  generateJobString = job: builtins.readFile (format.generate "jobfile" job);
> +  urlsFile = pkgs.writeText "urls.yaml" (lib.concatMapStringsSep "---\n" generateJobString cfg.jobs);
> +in
> +{
> +  options.services.urlwatch = {
> +    enable = lib.mkEnableOption ''
> +      url monitoring service
> +    '';

```suggestion
    enable = lib.mkEnableOption "url monitoring service";
```
We do not want the new lines here
