From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 00:37:27 +0000
Message-ID: <338281.rc1737560219@nixpkgs.nixlore.dev>
In-Reply-To: <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1737560219
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  subPackages = [ "cmd/nesting" ];
> +
> +  # See https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.2.1/Makefile?ref_type=tags#L22-24.
> +  #
> +  # Needed for "nesting version" to not show "dev".
> +  ldflags = [
> +    "-X ${ldflagsPackageVariablePrefix}.NAME=${pname}"

```suggestion
    "-X ${ldflagsPackageVariablePrefix}.NAME=nesting"
```
