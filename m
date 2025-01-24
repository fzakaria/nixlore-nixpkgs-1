From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: 1.25.2-unstable-2024-12-30 -> 2.0.0
Date: Fri, 24 Jan 2025 19:36:31 +0000
Message-ID: <376079.rc1929151324@nixpkgs.nixlore.dev>
In-Reply-To: <376079.rc1927755841@nixpkgs.nixlore.dev>
References: <376079@nixpkgs.nixlore.dev> <376079.rc1927755841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376079#discussion_r1929151324
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -65,15 +66,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    ++ (with python3Packages; [
> -      pytest-asyncio
> -      pytestCheckHook
> -    ]);
> +  nativeCheckInputs = with python3Packages; [
> +    pytest-asyncio
> +    pytestCheckHook
> +    versionCheckHook

woa, i seem to have been in the wrong, The python builders are special and the version check hook goes in nativeCheckInputs. Sorry, please revert the change :)
