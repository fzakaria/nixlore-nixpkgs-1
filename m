From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] python312Packages.spacy: 3.8.2 -> 3.8.3
Date: Mon, 06 Jan 2025 17:48:38 +0000
Message-ID: <371116.rc1904456454@nixpkgs.nixlore.dev>
In-Reply-To: <371116.patch.b37bab40e59e@nixpkgs.nixlore.dev>
References: <371116@nixpkgs.nixlore.dev> <371116.patch.b37bab40e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371116#discussion_r1904456454
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemd/default.nix b/pkgs/development/python-modules/pyemd/default.nix
> @@ -1,48 +1,56 @@
> [...]
>  
> -  propagatedBuildInputs = [ numpy ];
> +  dependencies = [ numpy ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  disabledTests = [
> +    # Assertion error

```suggestion
    # Broken with Numpy 2.x
    # https://github.com/wmayner/pyemd/issues/68
```
