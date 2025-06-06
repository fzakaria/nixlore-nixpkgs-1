From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clickhouse: Added Kafka engine/Keeper/S3 testcase
Date: Fri, 06 Jun 2025 12:29:03 +0000
Message-ID: <359653.rc2132106478@nixpkgs.nixlore.dev>
In-Reply-To: <359653.patch.2723c7650394@nixpkgs.nixlore.dev>
References: <359653@nixpkgs.nixlore.dev> <359653.patch.2723c7650394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359653#discussion_r2132106478
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -306,7 +306,7 @@ in
>    cinnamon-wayland = runTest ./cinnamon-wayland.nix;
>    cjdns = runTest ./cjdns.nix;
>    clatd = runTest ./clatd.nix;
> -  clickhouse = runTest ./clickhouse.nix;
> +  clickhouse = handleTest ./clickhouse { };

Please use `runTest` instead, see https://github.com/NixOS/nixpkgs/issues/386873
Take a look at `nginx-variants` test for an example of a nested tests which use `runTest`
