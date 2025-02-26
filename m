From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.llm-*: add tests
Date: Wed, 26 Feb 2025 03:25:26 +0000
Message-ID: <385116.rc1970844300@nixpkgs.nixlore.dev>
In-Reply-To: <385116.patch.a74bf4c435f6@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev> <385116.patch.a74bf4c435f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116#discussion_r1970844300
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix
> @@ -0,0 +1,24 @@
> [...]
> +in
> +runCommand "llm-ollama-test-llm-plugin"
> +  {
> +    nativeBuildInputs = [
> +      venv
> +      yq
> +    ];
> +    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

I think this may have uncovered an implicit dependency.
