From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Tue, 01 Oct 2024 14:57:49 +0000
Message-ID: <339059.rc1783021294@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1783021294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  imagemagick,
> +  makeWrapper,
> +  xdg-user-dirs,
> +}:
> +let
> +  # fetch simple-icons directly to avoid cloning with submodules,
> +  # which would also clone a whole copy of flutter
> +  simple-icons = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./simple-icons.json));

```suggestion
  simple-icons = fetchFromGitHub (lib.importJSON ./simple-icons.json);
```
