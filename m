From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Wed, 29 Jan 2025 15:12:28 +0000
Message-ID: <375143.rc1934074307@nixpkgs.nixlore.dev>
In-Reply-To: <375143.rc1933003543@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.rc1933003543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1934074307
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

> I tried the pytestCheckHook and it errored, mentioning **main**.py receiving incorrect arguments.

Ok let's keep it like this then.



> Running unittestCheckHook on both claims to be missing modules (such as ssh.session) when they're present running normally.

Weird... what package is supposed to provide those ? Themselves ?
