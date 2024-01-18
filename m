From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamodb-local: 2023-12-14 -> 2.2.1
Date: Thu, 18 Jan 2024 19:56:52 +0000
Message-ID: <279186.rc1457918871@nixpkgs.nixlore.dev>
In-Reply-To: <279186.rc1457902165@nixpkgs.nixlore.dev>
References: <279186@nixpkgs.nixlore.dev> <279186.rc1457902165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279186#discussion_r1457918871
X-GitHub-Login: shyim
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

yq provides it
https://github.com/NixOS/nixpkgs/assets/6224096/d868ec8b-4cb0-435e-a4c7-ae65be0c060d
