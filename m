From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 12 Dec 2024 21:33:31 +0000
Message-ID: <345554.rc1882916016@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1882552679@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1882552679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1882916016
X-GitHub-Login: vlaci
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

(background: tests need to setup coverage to work in subprocesses with signals, see https://pytest-cov.readthedocs.io/en/latest/subprocess-support.html#signal-handlers)
