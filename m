From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alan_2: unbreak on gcc 14, modernize; alan: modernize
Date: Mon, 21 Apr 2025 22:04:20 +0000
Message-ID: <400242.rc2053047329@nixpkgs.nixlore.dev>
In-Reply-To: <400242.patch.9656f3ca923a@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev> <400242.patch.9656f3ca923a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242#discussion_r2053047329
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

Here's another opportunity to improve things:

```suggestion
    rev = "7a4a5d0a344488c558cfaf38dbb30d971ca00cc5";
```

This is the commit hash of the tag, which would be more robust since upstream projects do sometimes alter tags.
