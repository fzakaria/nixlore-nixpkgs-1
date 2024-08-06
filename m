From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 06 Aug 2024 02:58:24 +0000
Message-ID: <323927.rc1704844823@nixpkgs.nixlore.dev>
In-Reply-To: <323927.r2220181428@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.r2220181428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1704844823
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    watchdog
> +  ];
> +
> +  buildInputs = [ portaudio ];
> +
> +  pythonRelaxDeps = true;
> +
> +  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ] ++ [ git ];

```suggestion
  nativeCheckInputs = (with python3.pkgs; [ pytestCheckHook ]) ++ [ git ];
```

`with` behaviour is a bit subtle.
