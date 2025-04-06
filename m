From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hassil: 2.2.3 -> 3.0.1
Date: Sun, 06 Apr 2025 13:06:58 +0000
Message-ID: <395928.rc2030147393@nixpkgs.nixlore.dev>
In-Reply-To: <395928.patch.9e0881cb51cc@nixpkgs.nixlore.dev>
References: <395928@nixpkgs.nixlore.dev> <395928.patch.9e0881cb51cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395928#discussion_r2030147393
X-GitHub-Login: Prince213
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

Probably simpler to just say

```suggestion
    changelog = "https://github.com/home-assistant/hassil/blob/v${version}/CHANGELOG.md";
```
