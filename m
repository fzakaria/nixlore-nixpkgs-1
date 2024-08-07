From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 05:09:54 +0000
Message-ID: <323927.rc1706388836@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1706388836
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    pyyaml
> +    rich
> +    scipy
> +    sounddevice
> +    soundfile
> +    streamlit
> +    watchdog
> +  ];

This worked for me for darwin:
```suggestion
  dependencies = with python311.pkgs; [
    aiohappyeyeballs
    backoff
    beautifulsoup4
    configargparse
    diff-match-patch
    diskcache
    flake8
    gitpython
    grep-ast
    importlib-resources
    jsonschema
    litellm
    networkx
    numpy
    packaging
    pathspec
    pillow
    playwright
    prompt-toolkit
    pypandoc
    pyyaml
    rich
    scipy
    sounddevice
    soundfile
    streamlit
    watchdog
  ] ++ lib.optionals (!tensorflow.meta.broken) [
    llama-index-core
    llama-index-embeddings-huggingface
  ];
```
