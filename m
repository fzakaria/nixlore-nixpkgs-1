From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Mon, 04 Dec 2023 00:57:52 +0000
Message-ID: <271387.rc1413270028@nixpkgs.nixlore.dev>
In-Reply-To: <271387.rc1412848592@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev> <271387.rc1412848592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#discussion_r1413270028
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
> @@ -6,28 +6,22 @@
> [...]
> +python3.pkgs.buildPythonApplication (finalAttrs: {
>    pname = "pyspread";
>    version = "2.2.2";
>    src = fetchPypi {
> -    inherit pname version;
> +    pname = "pyspread";
> +    inherit (finalAttrs) version;
>      hash = "sha256-vbBu/dMXQf14F7qWvyHX5T8/AkjeZhaQt1eQ6Nidpsc=";

In the case of `fetchPypi`, the `outPath` changes when `version` changes. The FOD package will be rebuild even when `hash` isn't changed.
