From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Wed, 05 Mar 2025 09:01:38 +0000
Message-ID: <338281.rc1980974609@nixpkgs.nixlore.dev>
In-Reply-To: <338281.rc1980898926@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.rc1980898926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1980974609
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  meta = {
> +    description = "Basic and opinionated daemon that sits in front of virtualization platforms";
> +    homepage = "https://gitlab.com/gitlab-org/fleeting/nesting";
> +    license = lib.licenses.mit;
> +    mainProgram = "nesting";
> +    maintainers = with lib.maintainers; [ commiterate ];
> +    # Only supports AArch64 for Darwin.
> +    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;

Swapped to `badPlatforms`.
