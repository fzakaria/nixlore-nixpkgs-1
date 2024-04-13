From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.30 -> 0.1.31
Date: Sat, 13 Apr 2024 08:07:01 +0000
Message-ID: <303708.rc1563853749@nixpkgs.nixlore.dev>
In-Reply-To: <303708.patch.3769ffed5960@nixpkgs.nixlore.dev>
References: <303708@nixpkgs.nixlore.dev> <303708.patch.3769ffed5960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303708#discussion_r1563853749
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -55,13 +56,20 @@ let
>    };
>  
>  
> -  validAccel = lib.assertOneOf "ollama.acceleration" acceleration [ null "rocm" "cuda" ];
> -
> +  validateAccel = lib.assertOneOf "ollama.acceleration" acceleration [ null "rocm" "cuda" ];

```suggestion
  validAccelerator = assert lib.assertOneOf "ollama.acceleration" acceleration [ null false "rocm" "cuda" ]; acceleration;
```

Then you don't have to `validateAccel &&` below
