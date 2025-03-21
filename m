From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Fri, 21 Mar 2025 00:42:22 +0000
Message-ID: <391402.rc2006665411@nixpkgs.nixlore.dev>
In-Reply-To: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.patch.89940769e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2006665411
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -3,58 +3,81 @@
> [...]
> +  makeLixScope =
> +    {
> +      lix,
> +      nix-eval-jobs,
> +    }:
> +    lib.makeScope newScope (
> +      self:
> +      lib.recurseIntoAttrs {

Should these package sets be `recurseIntoAttrs`? Should the top-level container be `recurseIntoAttrs` as well?
