From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:18:12 +0000
Message-ID: <363626.rc1878296888@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878296888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/package.nix b/pkgs/by-name/mu/multipass/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    hash = "sha256-xwEM7Zsjkyi91oNyiX0i1mIJfBOoJ/4X47JBEqP8xYY=";
> +    fetchSubmodules = true;
> +    leaveDotGit = true;
> +    postFetch = ''
> +      # Workaround for https://github.com/NixOS/nixpkgs/issues/8567
> +      cd $out
> +      rm -rf .git
> +    '';

```suggestion
    leaveDotGit = true;
    postFetch = ''
      # Workaround for https://github.com/NixOS/nixpkgs/issues/8567
      rm -rf $out/.git
    '';
```
but we do we even need leaveDotGit?
