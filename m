From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 08:45:42 +0000
Message-ID: <385592.rc1975030189@nixpkgs.nixlore.dev>
In-Reply-To: <385592.patch.2b3b74c58e51@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.patch.2b3b74c58e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1975030189
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
> @@ -13,28 +14,30 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>    nativeCheckInputs = with python3Packages; [
>      pytestCheckHook
> -    pytest-cov
> +    pytest-cov-stub
>      mock
>      typeguard
> +    writableTmpDirAsHomeHook

Same here regarding the mix of Python & non-Python inputs.
