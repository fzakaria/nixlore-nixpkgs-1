From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 00:22:38 +0000
Message-ID: <380731.rc2418234392@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2418234392
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,109 @@
> [...]
> +    dataDir = lib.mkOption {
> +      type = lib.types.path;
> +      default = "/var/lib/beszel-hub";
> +      description = "Data directory of beszel-hub.";
> +    };
> +
> +    environment = lib.mkOption {
> +      type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };

I don't think this needs to be a submodule.

```suggestion
      type = with lib.types; attrsOf str;
```
