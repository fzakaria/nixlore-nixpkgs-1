From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamodb-local: 2023-12-14 -> 2.2.1
Date: Thu, 18 Jan 2024 19:39:09 +0000
Message-ID: <279186.rc1457902165@nixpkgs.nixlore.dev>
In-Reply-To: <279186.patch.807e5439aff3@nixpkgs.nixlore.dev>
References: <279186@nixpkgs.nixlore.dev> <279186.patch.807e5439aff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279186#discussion_r1457902165
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dynamodb-local/package.nix b/pkgs/by-name/dy/dynamodb-local/package.nix
> @@ -29,6 +36,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    tests.version = testers.testVersion {
> +      package = dynamodb-local;
> +    };
> +    updateScript = writeShellScript "update-dynamodb-local" ''
> +      set -o errexit
> +      export PATH="${lib.makeBinPath [ curl jq yq common-updater-scripts ]}:$PATH"
> +
> +      NEW_VERSION=$(curl -s https://repo1.maven.org/maven2/com/amazonaws/DynamoDBLocal/maven-metadata.xml | xq -r '.metadata.versioning.latest')

`xq` missing from dependencies?
