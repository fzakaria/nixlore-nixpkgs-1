From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Sun, 13 Jul 2025 18:07:11 +0000
Message-ID: <423311.rc2203482131@nixpkgs.nixlore.dev>
In-Reply-To: <423311.patch.9522316d4f3d@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev> <423311.patch.9522316d4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#discussion_r2203482131
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-github-copilot/default.nix b/pkgs/development/python-modules/llm-github-copilot/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # Operation not permitted: '/var/empty/Library'
> +    "test_prompt"
> +    "test_model_variants"
> +    "test_options"
> +    "test_authenticator"
> +    "test_authenticator_has_valid_credentials"
> +    "test_authenticator_get_access_token"
> +  ];

This looks fishy, in my tests python did respect the home variable:

```
❯ python3
>>> import os
>>> os.path.expanduser('~')
'/Users/dwt'
>>> os.environ['HOME']
'/Users/dwt'
>>> os.environ['HOME'] = '/fnord'
>>> os.path.expanduser('~')
'/fnord'
```

So there seems to be something else going on.
