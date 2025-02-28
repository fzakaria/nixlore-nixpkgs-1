From: "karb94" <karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-urllib3: init at 0.50b0
Date: Fri, 28 Feb 2025 16:42:27 +0000
Message-ID: <379698.rc1975711673@nixpkgs.nixlore.dev>
In-Reply-To: <379698.rc1957113039@nixpkgs.nixlore.dev>
References: <379698@nixpkgs.nixlore.dev> <379698.rc1957113039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379698#discussion_r1975711673
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    httpretty
> +    opentelemetry-api
> +    opentelemetry-instrumentation
> +    opentelemetry-semantic-conventions
> +    opentelemetry-util-http
> +    urllib3
> +    wrapt
> +  ];

I had urllib3 as a hard dependency because [it is required to import the module](https://github.com/open-telemetry/opentelemetry-python-contrib/blob/2480f4e846286df1d0ae0a6a0bc7293bc9c88813/instrumentation/opentelemetry-instrumentation-urllib3/src/opentelemetry/instrumentation/urllib3/__init__.py#L93). The import check won't succeed otherwise. To be honest, it would be quite odd to have urllib3 as an optional dependency when it is part of the name of the package.
