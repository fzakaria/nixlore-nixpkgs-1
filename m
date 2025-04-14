From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cve-bin-tool: 3.3 -> 3.4
Date: Mon, 14 Apr 2025 20:54:49 +0000
Message-ID: <369188.rc2042913237@nixpkgs.nixlore.dev>
In-Reply-To: <369188.patch.96c8bfa278c1@nixpkgs.nixlore.dev>
References: <369188@nixpkgs.nixlore.dev> <369188.patch.96c8bfa278c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369188#discussion_r2042913237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -70,24 +43,38 @@ buildPythonApplication rec {
> [...]
> +  pythonRemoveDeps = [
> +    # gsutil is only called as a binary at runtime instead of being used as a library
> +    # since nixpkgs only contains the program the pythonRuntimeDepsCheckHook would otherwise always fail
> +    "gsutil"
> +  ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
> +  propagatedBuildInputs = [

Why propagate it instead of patching the exec call?
