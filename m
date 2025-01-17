From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 20:26:06 +0000
Message-ID: <373494.rc1920702869@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1920702869
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,20 +21,34 @@ let
> [...]
>      "x86_64-linux"
>      "aarch64-linux"
> +    "x86_64-darwin"
> +    "aarch64-darwin"
>    ];
>  
> -  src = sources.${stdenvNoCC.hostPlatform.system};
> +  source = sources.${stdenvNoCC.hostPlatform.system};

```suggestion
  src = sources.${buildPlatform.system};
```

Yes, rolling back to `src`
