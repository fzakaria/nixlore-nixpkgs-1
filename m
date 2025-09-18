From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Thu, 18 Sep 2025 08:21:37 +0000
Message-ID: <411357.rc2358012559@nixpkgs.nixlore.dev>
In-Reply-To: <411357.rc2345548547@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev> <411357.rc2345548547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#discussion_r2358012559
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installShellFiles,
> +  stdenv,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "tkn-pac";

`versionCheckHook` should now default to `meta.mainProgram` instead of `pname`. This is a relatively recent change though, so you probably need to rebase your branch onto current master. I don't want to unnecessarily delay this any further though, so I can do the rebase for you before merging, unless you want to do it yourself of course.
