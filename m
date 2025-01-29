From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Wed, 29 Jan 2025 00:08:07 +0000
Message-ID: <375143.rc1933028694@nixpkgs.nixlore.dev>
In-Reply-To: <375143.rc1933003543@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.rc1933003543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1933028694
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

Went and checked ssh-python and ssh2-python, the tests for both of them are broken and fail (despite working correctly when imported normally), so didn't add the test hook for them.
