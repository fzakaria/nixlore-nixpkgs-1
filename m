From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alan_2: unbreak on gcc 14, modernize; alan: modernize
Date: Mon, 28 Apr 2025 23:17:09 +0000
Message-ID: <400242.rc2064996151@nixpkgs.nixlore.dev>
In-Reply-To: <400242.rc2053047329@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev> <400242.rc2053047329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242#discussion_r2064996151
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alan/package.nix b/pkgs/by-name/al/alan/package.nix
> @@ -8,14 +8,14 @@
> [...]
>    pname = "alan";
>    version = "3.0beta8";
>  
>    src = fetchFromGitHub {
>      owner = "alan-if";
>      repo = "alan";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

In nixpkgs we generally use the tag if one is available, we already have a sha256 of the src to make sure we are getting the same source.
