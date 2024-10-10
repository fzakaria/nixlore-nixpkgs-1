From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txtai: 7.3.0 -> 7.4.0 plus fixes
Date: Thu, 10 Oct 2024 05:33:48 +0000
Message-ID: <347622.rc1794685096@nixpkgs.nixlore.dev>
In-Reply-To: <347622.patch.e86f07f12ece@nixpkgs.nixlore.dev>
References: <347622@nixpkgs.nixlore.dev> <347622.patch.e86f07f12ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347622#discussion_r1794685096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -176,23 +190,49 @@ buildPythonPackage {
> [...]
> -
> -  # some tests hang forever
> -  doCheck = false;
> -
> -  preCheck = ''
> -    export TRANSFORMERS_CACHE=$(mktemp -d)
> +  # The Python imports check runs huggingface-hub which needs a writable directory
> +  postInstall = ''

```suggestion
  postInstall = ''
```
Usually, we would do that in `preCheck`.
