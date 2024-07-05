From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemmi: init at 0.6.6
Date: Fri, 05 Jul 2024 02:33:18 +0000
Message-ID: <324704.rc1666170087@nixpkgs.nixlore.dev>
In-Reply-To: <324704.patch.e9060eb02973@nixpkgs.nixlore.dev>
References: <324704@nixpkgs.nixlore.dev> <324704.patch.e9060eb02973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324704#discussion_r1666170087
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemmi/package.nix b/pkgs/by-name/ge/gemmi/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  passthru.tests = {
> +    version = testers.testVersion { package = finalAttrs.finalPackage; };
> +  };
> +
> +  meta = {
> +    description = "Macromolecular crystallography library and utilities";
> +    homepage = "https://github.com/project-gemmi/gemmi";
> +    changelog = "https://github.com/project-gemmi/gemmi/releases/tag/${finalAttrs.src.rev}";

```suggestion
    changelog = "https://github.com/project-gemmi/gemmi/releases/tag/v${finalAttrs.version}";
```
this currently evaluates to `"https://github.com/project-gemmi/gemmi/releases/tag/refs/tags/v0.6.6"`, which is not a link to the actual changelog
