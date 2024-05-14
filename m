From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Tue, 14 May 2024 09:56:08 +0000
Message-ID: <308093.rc1599739494@nixpkgs.nixlore.dev>
In-Reply-To: <308093.patch.5ae544390a02@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev> <308093.patch.5ae544390a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#discussion_r1599739494
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
> @@ -1,55 +1,43 @@
> [...]
> -with py.pkgs;
> -
> -buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "ssh-mitm";
> -  version = "3.0.2";
> +  version = "4.1.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```

and then 

```
  build-system = with python3.pkgs; [
    hatchling
    hatch-requirements-txt
];
```

see https://github.com/ssh-mitm/ssh-mitm/blob/4.1.1/pyproject.toml#L1
