From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.14.0 -> 1.14.1
Date: Mon, 01 Apr 2024 01:45:33 +0000
Message-ID: <297488.rc1545888389@nixpkgs.nixlore.dev>
In-Reply-To: <297488.rc1545111201@nixpkgs.nixlore.dev>
References: <297488@nixpkgs.nixlore.dev> <297488.rc1545111201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297488#discussion_r1545888389
X-GitHub-Login: OmnipotentEntity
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

Does this mean you want me to write the githash directly on this line?  If so, I'm not sure I like that particular change.  It feels a little bit messy and magical.  In fact, if anything I'd rather add a comment explaining why it's required, rather than making it slightly more obtuse.
