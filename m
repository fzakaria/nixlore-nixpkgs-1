From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Wed, 29 Jan 2025 07:48:00 +0000
Message-ID: <375143.rc1933397176@nixpkgs.nixlore.dev>
In-Reply-To: <375143.rc1933003543@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.rc1933003543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1933397176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parallel-ssh/default.nix b/pkgs/development/python-modules/parallel-ssh/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    gevent
> +    ssh-python
> +    ssh2-python
> +  ];
> +
> +  pythonImportsCheck = [ "pssh" ];
> +

> parallel-ssh uses unittest and not pytest, adding `unittestCheckHook` works though, so including that.

Can you still try `pytestCheckHook` ? Sometimes, it is compatible.



> Went and checked ssh-python and ssh2-python, the tests for both of them are broken and fail (despite working correctly when imported normally), so didn't add the test hook for them.

What is the error ?
