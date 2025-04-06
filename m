From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hassil: 2.2.3 -> 3.0.1
Date: Sun, 06 Apr 2025 13:15:57 +0000
Message-ID: <395928.rc2030149741@nixpkgs.nixlore.dev>
In-Reply-To: <395928.rc2030147393@nixpkgs.nixlore.dev>
References: <395928@nixpkgs.nixlore.dev> <395928.rc2030147393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395928#discussion_r2030149741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hassil/default.nix b/pkgs/development/python-modules/hassil/default.nix
> @@ -37,10 +34,12 @@ buildPythonPackage {
> [...]
>  
> +  pythonImportsCheck = [ "hassil" ];
> +
>    nativeCheckInputs = [ pytestCheckHook ];
>  
>    meta = with lib; {
> -    changelog = "https://github.com/home-assistant/hassil/blob/${version}/CHANGELOG.md";
> +    changelog = "https://github.com/home-assistant/hassil/blob/${src.tag}/CHANGELOG.md";

Disagree, the `src.tag` is exactly what we want at that place in the URL.
