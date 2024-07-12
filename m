From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opentelemetry-instrumentation-botocore: init at 0.46b0
Date: Fri, 12 Jul 2024 14:31:33 +0000
Message-ID: <326504.rc1676020098@nixpkgs.nixlore.dev>
In-Reply-To: <326504.patch.1cbd18f4a46d@nixpkgs.nixlore.dev>
References: <326504@nixpkgs.nixlore.dev> <326504.patch.1cbd18f4a46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326504#discussion_r1676020098
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  dependencies = [
> +    opentelemetry-api
> +    opentelemetry-instrumentation
> +    opentelemetry-semantic-conventions
> +    opentelemetry-propagator-aws-xray
> +  ];
> +
> +  nativeCheckInputs = [ botocore ];

```suggestion
  nativeCheckInputs = [
    botocore
    pytestCheckHook
  ];
```
Could you add `pytestCheckHook` to set the checkPhase?
