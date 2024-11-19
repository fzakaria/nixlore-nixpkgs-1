From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: init at 0.5.0
Date: Tue, 19 Nov 2024 12:25:21 +0000
Message-ID: <357237.rc1848259219@nixpkgs.nixlore.dev>
In-Reply-To: <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
References: <357237@nixpkgs.nixlore.dev> <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357237#discussion_r1848259219
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "television";
> +  version = "0.5.0";
> +  src = fetchFromGitHub {
> +    owner = "alexpasmantier";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
No need to stringify the string again.
