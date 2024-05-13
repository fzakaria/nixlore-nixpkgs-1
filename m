From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.14.0 -> 1.14.1
Date: Mon, 13 May 2024 22:58:37 +0000
Message-ID: <297488.rc1599184944@nixpkgs.nixlore.dev>
In-Reply-To: <297488.rc1545111201@nixpkgs.nixlore.dev>
References: <297488@nixpkgs.nixlore.dev> <297488.rc1545111201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297488#discussion_r1599184944
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -28,14 +28,14 @@ assert lib.assertOneOf "backend" backend [ "opencl" "cuda" "tensorrt" "eigen" ];
> [...]
>      owner = "lightvector";
>      repo = "katago";
>      rev = "v${version}";
> -    sha256 = "sha256-0WB/weQIJkLXedcOJO7D/N85oXTufvbmyfIp8XdrACg=";
> +    sha256 = "sha256-ZdvHvrtSLwQ5vFMzLdJSJEiGcSent9iskPgpbL1TfhI=";
>    };
>  
>    fakegit = writeShellScriptBin "git" "echo ${githash}";

He may not like that `fakegit` is a part of the derivation, since all derivation arguments are also made available as environment variables. The `fakegit` definition could be hoisted up into a `let .. in` block or inlined where it is used. Both are fine since the resulting string value keeps track of context needed to build `fakegit`.
