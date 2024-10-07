From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-identity: init at 1.1.1
Date: Mon, 07 Oct 2024 19:30:08 +0000
Message-ID: <340786.rc1790766414@nixpkgs.nixlore.dev>
In-Reply-To: <340786.patch.98722542d9a6@nixpkgs.nixlore.dev>
References: <340786@nixpkgs.nixlore.dev> <340786.patch.98722542d9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340786#discussion_r1790766414
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-identity/package.nix b/pkgs/by-name/gi/git-identity/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "git-identity";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "madx";
> +    repo = "git-identity";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
Prevents eventual branch/tag mismatch.
