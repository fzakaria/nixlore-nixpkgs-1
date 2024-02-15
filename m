From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-klock: 0.5.0 -> 0.5.1
Date: Thu, 15 Feb 2024 22:03:32 +0000
Message-ID: <268373.rc1491722248@nixpkgs.nixlore.dev>
In-Reply-To: <268373.patch.3a35d0c2506a@nixpkgs.nixlore.dev>
References: <268373@nixpkgs.nixlore.dev> <268373.patch.3a35d0c2506a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268373#discussion_r1491722248
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-klock/default.nix b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
> @@ -1,17 +1,23 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ lib, buildGo121Module, fetchFromGitHub, makeWrapper }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, makeWrapper }:
```

go_1_21 is default, also in future overrides need to be done in all-packages.nix as per https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
