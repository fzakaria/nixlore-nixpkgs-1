From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Fri, 03 May 2024 12:21:57 +0000
Message-ID: <284568.rc1589128705@nixpkgs.nixlore.dev>
In-Reply-To: <284568.patch.dea296a3f200@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev> <284568.patch.dea296a3f200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#discussion_r1589128705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
> @@ -19,6 +23,27 @@ buildGoModule rec {
> [...]
> +        # Tests require Terraform, which is unfree.
> +        "TestGitHubWorkflow"
> +        "TestSimpleWorkflow_terraformLockFile"
> +        "TestGitHubWorkflowWithPolicyCheck"
> +        "TestDefaultProjectCommandBuilder_TerraformVersion"
> +      ];
> +    in
> +    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];

We should probably add something like skipTestNames or so to automatically populate this like pytestCheckHook is doing
