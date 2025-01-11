From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prometheus-client: ignore tests that fail in darwin sandbox
Date: Sat, 11 Jan 2025 10:18:15 +0000
Message-ID: <370974.rc1911959628@nixpkgs.nixlore.dev>
In-Reply-To: <370974.patch.6b4c745a8bb9@nixpkgs.nixlore.dev>
References: <370974@nixpkgs.nixlore.dev> <370974.patch.6b4c745a8bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370974#discussion_r1911959628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -32,6 +33,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "prometheus_client" ];
>  
> +  disabledTests = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    # fails in darwin sandbox: Operation not permitted
> +    "test_instance_ip_grouping_key"
> +  ];
> +

```suggestion
  __darwinAllowLocalNetworking = true;

```
Can you try that first please ?
