From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Wed, 29 Jan 2025 15:27:09 +0000
Message-ID: <375143.rc1934100206@nixpkgs.nixlore.dev>
In-Reply-To: <375143.rc1933003543@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.rc1933003543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1934100206
X-GitHub-Login: Infinidoge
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

Yeah. `python3.withPackages (p: [ p.ssh-python ])` (and ssh2-python) provides ssh.session and ssh2.session, but they fail to be found in the tests. Don't know why.
