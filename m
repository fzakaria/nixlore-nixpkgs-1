From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Mon, 30 Dec 2024 16:24:09 +0000
Message-ID: <369386.rc1899655765@nixpkgs.nixlore.dev>
In-Reply-To: <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1899655765
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "lm4flash";
> +  version = "0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "utzig";
> +    repo = "lm4tools";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
nit: this alternative was recently added to avoid accidentally fetching a branch with the same name as the tag
