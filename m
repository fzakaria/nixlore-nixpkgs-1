From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: rename python3 -> python
Date: Fri, 04 Apr 2025 13:20:38 +0000
Message-ID: <396025.rc2028804641@nixpkgs.nixlore.dev>
In-Reply-To: <396025.patch.0f8342b5f490@nixpkgs.nixlore.dev>
References: <396025@nixpkgs.nixlore.dev> <396025.patch.0f8342b5f490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396025#discussion_r2028804641
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -85,7 +85,7 @@ buildPythonApplication rec {
>      [
>        (replaceVars ./0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch {
>          UKIFY = "${systemdForMkosi}/lib/systemd/ukify";
> -        PYTHON_PEFILE = "${python3pefile}/bin/python3.12";
> +        PYTHON_PEFILE = "${pythonWithPefile}/bin/python3.12";

```suggestion
        PYTHON_PEFILE = lib.getExe pythonWithPefile;
```
Would be accurate for different default Python version
