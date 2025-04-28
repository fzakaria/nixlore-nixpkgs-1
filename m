From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alan_2: unbreak on gcc 14, modernize; alan: modernize
Date: Mon, 28 Apr 2025 22:39:48 +0000
Message-ID: <400242.rc2064943780@nixpkgs.nixlore.dev>
In-Reply-To: <400242.rc2053047329@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev> <400242.rc2053047329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242#discussion_r2064943780
X-GitHub-Login: neilmayhew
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

Based on past history, I think it's very unlikely this project would alter a tag, so I think we can keep the version as it is. However, common practice is to use a hash rather than a tag name and I regret setting it up that way when I created the package. However, I can change it when I create the follow-up PR for `3.0beta9`.
