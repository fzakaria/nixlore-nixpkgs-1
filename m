From: "pixL404" <pixL404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update NixOS Module evremap
Date: Mon, 09 Dec 2024 01:19:55 +0000
Message-ID: <362661.rc1875142328@nixpkgs.nixlore.dev>
In-Reply-To: <362661.rc1875040162@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev> <362661.rc1875040162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661#discussion_r1875142328
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
> @@ -117,7 +129,9 @@ in
>        description = "evremap - keyboard input remapper";
>        wantedBy = [ "multi-user.target" ];
>  
> -      script = "${lib.getExe pkgs.evremap} remap ${format.generate "evremap.toml" cfg.settings}";
> +      script = "${lib.getExe pkgs.evremap} remap ${
> +        format.generate "evremap.toml" (lib.attrsets.filterAttrs (n: v: v != null) cfg.settings)

that does make a lot more sense than my assumption you were talking about my changes only

I think this should be satisfying then?

```nix
let
  cfg = config.services.evremap;
  format = pkgs.formats.toml { };
  settings = lib.attrsets.filterAttrs (n: v: v != null) cfg.settings;
  configFile = format.generate "evremap.toml" settings;

...

  script = "${lib.getExe pkgs.evremap} remap ${configFile}";
```

I can push this if you think its fitting.

What should we do about the description of `phys` and the reboot thing?
