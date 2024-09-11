From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] do not pass VFILES if version >= 1.1.0
Date: Wed, 11 Sep 2024 10:39:37 +0000
Message-ID: <341171.rc1754003649@nixpkgs.nixlore.dev>
In-Reply-To: <341171.patch.dc9a7f716dd0@nixpkgs.nixlore.dev>
References: <341171@nixpkgs.nixlore.dev> <341171.patch.dc9a7f716dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341171#discussion_r1754003649
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -43,4 +41,7 @@ hb.overrideAttrs (o:
>    //
>    lib.optionalAttrs (lib.versions.isGe "1.1.0" o.version || o.version == "dev")
>    { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
> +  //
> +  lib.optionalAttrs (lib.versions.isLt "1.1.0" o.version)
> +  { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; }

```suggestion
  (if lib.versions.isGe "1.1.0" o.version || o.version == "dev" then
   { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
   else
   { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; })
```
