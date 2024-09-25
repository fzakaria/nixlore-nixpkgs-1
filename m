From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ngs-tools, python312Packages.ngs-tools: init at 1.8.5
Date: Wed, 25 Sep 2024 00:24:35 +0000
Message-ID: <344240.rc1774249207@nixpkgs.nixlore.dev>
In-Reply-To: <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
References: <344240@nixpkgs.nixlore.dev> <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344240#discussion_r1774249207
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    shortuuid
> +    tqdm
> +    typing-extensions
> +  ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +  pythonImportsCheck = [ "ngs_tools" ];
> +

Could you enable tests with `pytestCheckHook` or similar?

> Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
