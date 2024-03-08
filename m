From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyp: 1.1.0 -> 1.2.0
Date: Fri, 08 Mar 2024 02:12:39 +0000
Message-ID: <292693.rc1517078622@nixpkgs.nixlore.dev>
In-Reply-To: <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev> <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693#discussion_r1517078622
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
> @@ -1,56 +1,68 @@
> [...]
> -    homepage = "https://github.com/hauntsaninja/pyp";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ rmcgibbo ];
> -   };
> -}
> +    disabled = pythonOlder "3.6";
> +
> +    nativeBuildInputs = [

```suggestion
    build-system = [
```
We have changed to use `build-system` instead of `nativeBuildInputs` recently.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
