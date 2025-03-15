From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-later: relax python-json-logger
Date: Sat, 15 Mar 2025 13:46:51 +0000
Message-ID: <390118.rc1996866603@nixpkgs.nixlore.dev>
In-Reply-To: <390118.patch.5ba3e374e92d@nixpkgs.nixlore.dev>
References: <390118@nixpkgs.nixlore.dev> <390118.patch.5ba3e374e92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390118#discussion_r1996866603
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/later.nix b/pkgs/tools/admin/ansible/later.nix
> @@ -43,20 +45,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  pythonImportsCheck = [
> -    "ansiblelater"
> -  ];
> +  pythonImportsCheck = [ "ansiblelater" ];
>  
>    preCheck = ''
>      export HOME="$TMPDIR"
>    '';

We can use `writableTmpDirAsHomeHook` here.
