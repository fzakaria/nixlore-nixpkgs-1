From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 17:31:10 +0000
Message-ID: <290743.rc1503037223@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503037223
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -51,6 +51,23 @@ struct Location {
>      pub column: usize,
>  }
> 
> +impl Location {
> +    // Returns the [file] field, but relative to Nixpkgs
> +    fn relative_file(&self, nixpkgs_path: &Path) -> anyhow::Result<PathBuf> {

Future: This makes me think that Nixpkgs object ought to be passed in here, then use its `.path`
