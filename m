From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 13:03:33 +0000
Message-ID: <310158.rc1605787556@nixpkgs.nixlore.dev>
In-Reply-To: <310158.rc1605750529@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev> <310158.rc1605750529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#discussion_r1605787556
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -1,37 +1,60 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
>  
>    src = fetchFromGitHub {
>      owner = "kxxt";
> -    repo = "tracexec";
> +    repo = pname;
>      rev = "v${version}";

The reason behind this change is that without explicitly referring to either tags or branches, it's unclear what the package is supposed to follow
