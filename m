From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypertimer: init at 0.2.3
Date: Mon, 09 Dec 2024 13:37:45 +0000
Message-ID: <363006.rc1875995422@nixpkgs.nixlore.dev>
In-Reply-To: <363006.rc1875170729@nixpkgs.nixlore.dev>
References: <363006@nixpkgs.nixlore.dev> <363006.rc1875170729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363006#discussion_r1875995422
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypertimer/package.nix b/pkgs/by-name/hy/hypertimer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "hypertimer";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "unfa";
> +    repo = "hypertimer";
> +    rev = version;

This didn't work for me.
```
       error: function 'anonymous lambda' called without required argument 'rev'
       at /path/nixpkgs/pkgs/build-support/fetchgithub/default.nix:4:1:
            3| lib.makeOverridable (
            4| { owner, repo, rev, name ? "source"
             | ^
            5| , fetchSubmodules ? false, leaveDotGit ? null

```
