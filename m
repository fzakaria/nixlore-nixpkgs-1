From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 12 Dec 2024 21:26:08 +0000
Message-ID: <345554.rc1882907484@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1882552679@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1882552679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1882907484
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
> +  ];
> +
> +  nativeCheckInputs =
> +    with python3.pkgs;
> +    [
> +      pytestCheckHook
> +      pytest-cov

Can you expand on that? Didn't work [before](https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795188207) nor does it work now `ModuleNotFoundError: No module named 'pytest_cov.embed'`
