From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Wed, 05 Mar 2025 08:35:28 +0000
Message-ID: <338281.rc1980931658@nixpkgs.nixlore.dev>
In-Reply-To: <338281.rc1980898926@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.rc1980898926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1980931658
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

Upstream's README says `x86_64-darwin` _should_ be supported for macOS + Parallels VMs.

https://gitlab.com/gitlab-org/fleeting/nesting/-/tree/v0.3.0?ref_type=tags#macos-host

In practice, however, their CI only builds `x86_64-linux` and `aarch64-darwin`.

https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.3.0/.gitlab/ci/build.gitlab-ci.yml?ref_type=tags

I don't see how they'll support `x86_64-darwin` since it's one of their dependencies, not themselves, that dropped support for `x86_64-darwin`. Unless they're planning on rewriting that external library functionality themselves (seems unlikely given the slow progress on `nesting`), it's not going to happen.
