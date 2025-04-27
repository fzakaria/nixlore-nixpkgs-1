From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rendez and reunion: init at unstable-2025-04-20
Date: Sun, 27 Apr 2025 15:36:56 +0000
Message-ID: <401111.rc2062661379@nixpkgs.nixlore.dev>
In-Reply-To: <401111.patch.ef86edfcf172@nixpkgs.nixlore.dev>
References: <401111@nixpkgs.nixlore.dev> <401111.patch.ef86edfcf172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401111#discussion_r2062661379
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rendez/default.nix b/pkgs/development/python-modules/rendez/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  requests,
> +  stem,
> +  toml,
> +  unittestCheckHook,
> +}:
> +buildPythonPackage {
> +  pname = "rendez";
> +  version = "unstable-2025-04-20";

https://github.com/NixOS/nixpkgs/blob/ea517c04f2fd39382057616b0cadfe979b70626f/pkgs/README.md#versioning

```suggestion
  version = "1.2.1-unstable-2025-04-20";
```

And maybe consider adding a `passthru.updateScript` with `unstableGitUpdater`, to make updating the package and keeping this value correct an automated process :slightly_smiling_face:.
