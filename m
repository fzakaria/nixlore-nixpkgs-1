From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Thu, 11 Dec 2025 01:01:58 +0000
Message-ID: <356882.rc2608766374@nixpkgs.nixlore.dev>
In-Reply-To: <356882.patch.4b3bacf9bd34@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.patch.4b3bacf9bd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r2608766374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -48,45 +66,91 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +    "flask"
> +    "flask-limiter"
> +    "lxml"
> +    "pypdf"
> +    "regex"
> +  ];
> +
> +  nativeCheckInputs = lib.flatten (lib.attrValues optional-dependencies);

What's the point if you don't include `pytestCheckHook`?
