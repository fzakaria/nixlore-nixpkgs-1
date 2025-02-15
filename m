From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-urllib3: init at 0.50b0
Date: Sat, 15 Feb 2025 12:55:01 +0000
Message-ID: <379698.rc1957113150@nixpkgs.nixlore.dev>
In-Reply-To: <379698.patch.8f1066ad2f0f@nixpkgs.nixlore.dev>
References: <379698@nixpkgs.nixlore.dev> <379698.patch.8f1066ad2f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379698#discussion_r1957113150
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +buildPythonPackage rec {
> +  inherit (opentelemetry-instrumentation) version src;
> +  pname = "opentelemetry-instrumentation-urllib3";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/${pname}";

```suggestion
  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-urllib3";
```
