From: "saiintbrisson" <saiintbrisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Tue, 29 Oct 2024 22:53:12 +0000
Message-ID: <352221.rc1821624611@nixpkgs.nixlore.dev>
In-Reply-To: <352221.patch.4668654ebd4c@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev> <352221.patch.4668654ebd4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#discussion_r1821624611
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -103,6 +96,14 @@ buildGoModule rec {
> [...]
> +        "TestProgressEvents"
> +        # This test depends on having a PULUMI_ACCESS_TOKEN but is not skipped when one is not provided.
> +        # Other tests are skipped when the env var is missing. I guess they forgot about this one.
> +        "TestPulumiNewSetsTemplateTag/python"
> +        # Both tests require having a "pulumi-language-yaml" plugin installed since pulumi/pulumi#17285,
> +        # which I'm not sure how to add.
> +        "TestProjectNameDefaults"
> +        "TestProjectNameOverrides"

Pulumi tests are very flaky.
