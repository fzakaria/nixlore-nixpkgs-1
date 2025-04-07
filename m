From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 05:15:44 +0000
Message-ID: <396506.rc2030466559@nixpkgs.nixlore.dev>
In-Reply-To: <396506.patch.085942412c45@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.patch.085942412c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2030466559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic.nix b/nixos/tests/cosmic.nix
> @@ -0,0 +1,127 @@
> +{
> +  lib,
> +  pkgs,

```
evaluation warning: Do not use the `pkgs` module argument in tests you want to run on darwin. It is ambiguous, and many tests are broken because of it. If you need to use a package on the VM host, use `hostPkgs`. Otherwise, use `config.node.pkgs`, or `config.nodes.<name>.nixpkgs.pkgs`.
```
I get this warning at evaluation.
