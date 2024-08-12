From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Mon, 12 Aug 2024 08:41:01 +0000
Message-ID: <323927.rc1713369029@nixpkgs.nixlore.dev>
In-Reply-To: <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1713369029
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    "test_get_commit_message"
> +
> +    # Expected 'launch_gui' to have been called once
> +    "test_browser_flag_imports_streamlit"
> +
> +    # fails on darwin
> +    "test_dark_mode_sets_code_theme"
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # fails on darwin
    "test_dark_mode_sets_code_theme"
    "test_default_env_file_sets_automatic_variable"
  ];
```
One more test needs to be disabled.
Now I can build it on darwin.
