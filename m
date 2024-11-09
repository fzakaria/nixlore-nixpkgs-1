From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:47:38 +0000
Message-ID: <354836.rc1835532593@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1835530170@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1835530170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835532593
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-signal-webhooks/default.nix b/pkgs/development/python-modules/django-signal-webhooks/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "test_webhook_e2e__single_webhook__timeout"
> +    "test_webhook_e2e__single_webhook__ngrok"
> +    "test_webhook_api__exists"
> +    # TypeErorr: 'str' object is not callable
> +    "test_webhook__custom_setup"
> +  ];
> +
> +  # Cannot do pythonImportsCheck as it requires Django settings to be configured.

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh, it's a slightly more complicated `python -c 'import <module name>'` so we don't have django set up as needed in the environment.

Same reason why other packages can't do pythonImportsCheck.
