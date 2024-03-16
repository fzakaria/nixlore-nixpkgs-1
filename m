From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: 0.3 -> 0.3-unstable-2024-03-16
Date: Sat, 16 Mar 2024 22:33:33 +0000
Message-ID: <296470.rc1527308029@nixpkgs.nixlore.dev>
In-Reply-To: <296470.patch.143bb150359e@nixpkgs.nixlore.dev>
References: <296470@nixpkgs.nixlore.dev> <296470.patch.143bb150359e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296470#discussion_r1527308029
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
> @@ -1,27 +1,18 @@
> [...]
> +  version = "0.3-unstable-2024-03-16";
>  
>    src = fetchFromGitHub {
>      owner = "medusalix";
> -    repo = pname;
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-h+j4xCV9R6hp9trsv1NByh9m0UBafOz42ZuYUjclILE=";
> +    repo = finalAttrs.pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
