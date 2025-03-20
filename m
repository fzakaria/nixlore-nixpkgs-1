From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 16:53:12 +0000
Message-ID: <385040.rc2006073843@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006073843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -578,6 +642,51 @@ in
> [...]
> +                    "file.send-compressed" = "ON";
> +                  };
> +              };
> +              "file.custom-handler" = {
> +                extension = [ ".php" ];
> +                "fastcgi.document_root" = "${package}";
> +                "fastcgi.connect" = {
> +                  port = "${fpm.socket}";

```suggestion
                "fastcgi.document_root" = package;
                "fastcgi.connect" = {
                  port = fpm.socket;
```
