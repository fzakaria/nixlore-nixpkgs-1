From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pico-sdk: switch to finalAttrs pattern.
Date: Tue, 23 Jul 2024 16:14:52 +0000
Message-ID: <329438.rc1688343994@nixpkgs.nixlore.dev>
In-Reply-To: <329438.patch.8946018b0391@nixpkgs.nixlore.dev>
References: <329438@nixpkgs.nixlore.dev> <329438.patch.8946018b0391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329438#discussion_r1688343994
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -1,21 +1,21 @@
> [...]
>    version = "1.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "raspberrypi";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-JNcxd86XNNiPkvipVFR3X255boMmq+YcuJXUP4JwInU=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "pico-sdk";
```

never use `finalAttrs.pname` in a url, see #326683
