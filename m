From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/metabase: add package option
Date: Mon, 02 Dec 2024 11:39:06 +0000
Message-ID: <334804.rc1865700671@nixpkgs.nixlore.dev>
In-Reply-To: <334804.patch.d6683b666755@nixpkgs.nixlore.dev>
References: <334804@nixpkgs.nixlore.dev> <334804.patch.d6683b666755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334804#discussion_r1865700671
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -92,7 +94,7 @@ in {
>        serviceConfig = {
>          DynamicUser = true;
>          StateDirectory = baseNameOf dataDir;
> -        ExecStart = "${pkgs.metabase}/bin/metabase";
> +        ExecStart = "${cfg.package}/bin/metabase";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
LGTM otherwise
