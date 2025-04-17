From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-dl: use writableTmpDirAsHomeHook
Date: Thu, 17 Apr 2025 08:55:24 +0000
Message-ID: <398906.rc2048533909@nixpkgs.nixlore.dev>
In-Reply-To: <398906.patch.d908f957550e@nixpkgs.nixlore.dev>
References: <398906@nixpkgs.nixlore.dev> <398906.patch.d908f957550e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398906#discussion_r2048533909
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
> @@ -38,6 +39,7 @@ python3Packages.buildPythonApplication rec {
>  
>    nativeCheckInputs = [
>      python3Packages.pytestCheckHook
> +    writableTmpDirAsHomeHook

This should go in nativeInstallCheckInputs, to make it exactly equivalent to the previous version.
