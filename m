From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: mongodb-5_0 -> mongodb-7_0; mongodb-5_0: drop; unifi: unifi7 -> unifi8; unifi{7,-video}: drop
Date: Sat, 05 Oct 2024 18:43:04 +0000
Message-ID: <345625.rc1788675138@nixpkgs.nixlore.dev>
In-Reply-To: <345625.patch.b0395df085e4@nixpkgs.nixlore.dev>
References: <345625@nixpkgs.nixlore.dev> <345625.patch.b0395df085e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345625#discussion_r1788675138
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -27,24 +27,19 @@ in
> [...]
>      services.unifi.mongodbPackage = lib.mkPackageOption pkgs "mongodb" {
> -      default = "mongodb-5_0";
> -      extraDescription = ''
> -        ::: {.note}
> -        unifi7 officially only supports mongodb up until 4.4 but works with 5.0.
> -        :::
> -      '';
> +      default = "mongodb-7_0";

```suggestion
      default = "mongodb-6_0";
```

https://www.mongodb.com/docs/manual/release-notes/7.0-upgrade-standalone/#upgrade-version-path
> To upgrade an existing MongoDB deployment to 7.0, you must be running a 6.0-series release.
> 
> To upgrade from a version earlier than the 6.0-series, you must successively upgrade major releases until you have upgraded to 6.0-series. For example, if you are running a 5.0-series, you must [upgrade first to 6.0](https://www.mongodb.com/docs/manual/release-notes/6.0/#std-label-6.0-upgrade) before you can upgrade to 7.0.
