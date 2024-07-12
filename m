From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-benchmark: init at 1.7.1
Date: Fri, 12 Jul 2024 13:12:40 +0000
Message-ID: <326521.rc1675868672@nixpkgs.nixlore.dev>
In-Reply-To: <326521.patch.401a89cba972@nixpkgs.nixlore.dev>
References: <326521@nixpkgs.nixlore.dev> <326521.patch.401a89cba972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326521#discussion_r1675868672
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensearch-benchmark/package.nix b/pkgs/by-name/op/opensearch-benchmark/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +, fetchPypi
> +}:
> +let
> +  python = python3.override {
> +    self = python;
> +    packageOverrides = self: super: {
> +      opensearch-py = super.opensearch-py.overridePythonAttrs (oldAttrs: rec {
> +        nativeCheckInputs = oldAttrs.nativeCheckInputs ++ [

Use guards:

```suggestion
        nativeCheckInputs = (oldAttrs.nativeCheckInputs or [ ]) ++ [
```
