From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 18 Jan 2025 07:50:19 +0000
Message-ID: <374527.rc1921002854@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.ca8edebf6115@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.ca8edebf6115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1921002854
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "scipopt-scip";
> +  version = "9.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "scipopt";
> +    repo = "scip";
> +    rev = "v920";
> +    sha256 = "sha256-F9PBnPuGh+vDYuBL9R0pWg0PUiDrrKT4YdOH1K22dRk=";

```suggestion
    tag = "v${lib.replaceStrings [ "." ] [ "" ] version}";
    hash = "sha256-F9PBnPuGh+vDYuBL9R0pWg0PUiDrrKT4YdOH1K22dRk=";
```
