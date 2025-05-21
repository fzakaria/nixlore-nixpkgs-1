From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {k3s,nixos/kubernetes}: use util-linux.withPatches
Date: Wed, 21 May 2025 09:04:41 +0000
Message-ID: <409332.rc2099767907@nixpkgs.nixlore.dev>
In-Reply-To: <409332.patch.0902abb6a779@nixpkgs.nixlore.dev>
References: <409332@nixpkgs.nixlore.dev> <409332.patch.0902abb6a779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409332#discussion_r2099767907
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -333,16 +333,10 @@ let
> [...]
> -      ++ lib.singleton (fetchpatch {
> -        url = "https://github.com/util-linux/util-linux/commit/7dbfe31a83f45d5aef2b508697e9511c569ffbc8.patch";
> -        hash = "sha256-bJqpZiPli5Pm/XpDA445Ab5jesXrlcnaO6e4V0B3rSw=";
> -      });
> -  });
> +  # TODO (#409339): remove this patch. We had to add it to avoid a mass rebuild
> +  # for the 25.05 release. Once the staging cycle referenced in the above PR completes,
> +  # switch back to plain util-linux.

nit

```suggestion
  # switch back to plain util-linuxMinimal.
```
