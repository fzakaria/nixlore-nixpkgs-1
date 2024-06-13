From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kafka: versions cleanup and drop older
Date: Thu, 13 Jun 2024 17:08:29 +0000
Message-ID: <287036.rc1638597150@nixpkgs.nixlore.dev>
In-Reply-To: <287036.patch.412cce138891@nixpkgs.nixlore.dev>
References: <287036@nixpkgs.nixlore.dev> <287036.patch.412cce138891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287036#discussion_r1638597150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18328,14 +18328,12 @@ with pkgs;
> [...]
> -  apacheKafka_3_2 = callPackage ../servers/apache-kafka { majorVersion = "3.2"; };
> -  apacheKafka_3_3 = callPackage ../servers/apache-kafka { majorVersion = "3.3"; };
> -  apacheKafka_3_4 = callPackage ../servers/apache-kafka { majorVersion = "3.4"; };
> -  apacheKafka_3_5 = callPackage ../servers/apache-kafka { majorVersion = "3.5"; };
> +  apacheKafkaVersions = callPackages ../servers/apache-kafka { };
> +  inherit (apacheKafkaVersions)
> +    apacheKafka_3_5
> +    apacheKafka_3_6;

```suggestion
  inherit (callPackages ../servers/apache-kafka { })
    apacheKafka_3_5
    apacheKafka_3_6;
```
