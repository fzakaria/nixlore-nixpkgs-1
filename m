From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tigerbeetle: init module
Date: Fri, 19 Jan 2024 21:20:04 +0000
Message-ID: <279511.rc1459792623@nixpkgs.nixlore.dev>
In-Reply-To: <279511.rc1459634533@nixpkgs.nixlore.dev>
References: <279511@nixpkgs.nixlore.dev> <279511.rc1459634533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279511#discussion_r1459792623
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/tigerbeetle.nix b/nixos/modules/services/databases/tigerbeetle.nix
> @@ -0,0 +1,115 @@
> [...]
> +          DynamicUser = true;
> +          ProtectHome = true;
> +          DevicePolicy = "closed";
> +
> +          StateDirectory = "tigerbeetle";
> +          StateDirectoryMode = 700;
> +
> +          ExecStart = "${lib.getExe cfg.package} start --cache-grid=${cfg.cacheGridSize} --addresses=${builtins.concatStringsSep "," cfg.addresses} ${replicaDataPath}";

Thanks for the review! This is addressed now.
