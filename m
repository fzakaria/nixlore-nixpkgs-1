From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:45:39 +0000
Message-ID: <263203.rc1370849454@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.59e37267556e@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.59e37267556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370849454
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/var.nix b/nixos/tests/activation/var.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  nodes.machine = { };
> +
> +  testScript = ''
> +    assert machine.succeed("stat -c '%a' /var/tmp") == "1755\n"
> +    assert machine.succeed("stat -c '%a' /var/empty") == "555\n"
> +    assert machine.succeed("stat -c '%U' /var/empty") == "root\n"
> +    assert machine.succeed("stat -c '%G' /var/empty") == "root\n"

Could also check the immutable attr using `lsattr -d`
