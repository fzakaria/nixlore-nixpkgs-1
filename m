From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicotine-plus: 3.3.7 -> 3.3.8; refactor to remove rec
Date: Sun, 02 Mar 2025 16:24:45 +0000
Message-ID: <384984.rc1976665030@nixpkgs.nixlore.dev>
In-Reply-To: <384984.patch.96e91a296648@nixpkgs.nixlore.dev>
References: <384984@nixpkgs.nixlore.dev> <384984.patch.96e91a296648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384984#discussion_r1976665030
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
> @@ -10,15 +10,19 @@
> [...]
> +in
> +python3Packages.buildPythonApplication {
> +  inherit pname version;
>    pyproject = true;
>    src = fetchFromGitHub {
>      owner = "nicotine-plus";
> -    repo = "nicotine-plus";
> +    repo = pname;

`= pname` is considered an anti-pattern, please revert this change
