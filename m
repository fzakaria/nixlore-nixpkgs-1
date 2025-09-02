From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Tue, 02 Sep 2025 17:06:17 +0000
Message-ID: <400941.rc2316685716@nixpkgs.nixlore.dev>
In-Reply-To: <400941.patch.fae41a5ee90b@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev> <400941.patch.fae41a5ee90b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#discussion_r2316685716
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,352 @@
> [...]
> +  findutils,
> +  diffutils,
> +  gnupatch,
> +  file,
> +  installShellFiles,
> +  python3,
> +  # Apple dependencies
> +  cctools,

I suspect that you only need `cctools.libtool` rather than the full thing, but this is not a blocker, especially if you would have a hard time iterating on it yourself. (Applying for access on the [community builder](https://nix-community.org/community-builders/) may reduce future Darwin woes, but it’s okay to just ping `@NixOS/darwin-maintainers` for any issues that come up and not care about them if nobody shows up to help within a few days.)
