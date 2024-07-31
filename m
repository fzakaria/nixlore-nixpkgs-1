From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] translatelocally: wayland, unstable-2023-09-20 -> 0-unstable-2024-05-12, update models
Date: Wed, 31 Jul 2024 12:08:43 +0000
Message-ID: <331242.rc1698399511@nixpkgs.nixlore.dev>
In-Reply-To: <331242.patch.810a9baede42@nixpkgs.nixlore.dev>
References: <331242@nixpkgs.nixlore.dev> <331242.patch.810a9baede42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331242#discussion_r1698399511
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/models.json b/pkgs/misc/translatelocally-models/models.json
> @@ -1,149 +1,233 @@
> [...]
> +  },
> +  {
> +    "version": 2.0,
> +    "checksum": "829203cf37b7bdc4ac0cbee206d40eb48bb8d8f6d73fba0c0e6dec8cd25a3448",
> +    "url": "https://data.statmt.org/bergamot/models/isen/isen.student.tiny11.v2.829203cf37b7bdc4.tar.gz",
>      "name": "Icelandic-English tiny",
>      "code": "is-en-tiny"
>    },

The Icelandic-English model was previously marked as broken.
This update seems to be fixing it.
Could you remove the broken marker from `translate-locally/default.nix`?

```diff
--- a/pkgs/misc/translatelocally-models/default.nix
+++ b/pkgs/misc/translatelocally-models/default.nix
@@ -34,10 +34,5 @@ let
     lib.listToAttrs (map (withCodeAsKey mkModelPackage) modelSpecs);
 
 in allModelPkgs // {
-  is-en-tiny = allModelPkgs.is-en-tiny.overrideAttrs (super: {
-    # missing model https://github.com/XapaJIaMnu/translateLocally/issues/147
-    meta = super.meta // { broken = true; };
-  });
-} // {
   passthru.updateScript = ./update.sh;
 }
```
