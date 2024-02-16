From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 00:15:22 +0000
Message-ID: <289165.rc1491815455@nixpkgs.nixlore.dev>
In-Reply-To: <289165.patch.e9b22ae2340e@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev> <289165.patch.e9b22ae2340e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165#discussion_r1491815455
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,36 +1,55 @@
> [...]
> -    # see https://github.com/ggerganov/llama.cpp/issues/2975
> -    ./disable-gqa.patch
> -
> -    # replace the call to the bundled llama-cpp-server with the one in the llama-cpp package
> -    ./set-llamacpp-path.patch
> -  ];
> +  buildInputs = [ llama_lib ]
> +    ++ llama_lib.buildInputs

I'm not quite sure why this is necessary. That's... not what shared libraries normally need?
