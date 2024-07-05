From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Fri, 05 Jul 2024 02:37:01 +0000
Message-ID: <324637.rc1666171465@nixpkgs.nixlore.dev>
In-Reply-To: <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1666171465
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "surfer";
> +  version = "v0.2.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "surfer-project";
> +    repo = pname;

```suggestion
    repo = "surfer";
```
it's bad practice to conflate the package name and repository name. see https://github.com/NixOS/nixpkgs/issues/277994
