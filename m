From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Tue, 05 Mar 2024 10:14:33 +0000
Message-ID: <292863.rc1512570430@nixpkgs.nixlore.dev>
In-Reply-To: <292863.rc1511976178@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.rc1511976178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1512570430
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/package.nix b/pkgs/by-name/ss/ssh-openpgp-auth/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postInstall = ''
> +    export HOME=$(mktemp -d)
> +    just generate manpages ${pname} $out/share/man/man1
> +    just generate shell_completions ${pname} shell_completions
> +    installShellCompletion --cmd ${pname} \
> +      --bash shell_completions/${pname}.bash \
> +      --fish shell_completions/${pname}.fish \
> +      --zsh  shell_completions/_${pname}

You are right.. I inherited these lines from [upstream's `package.nix`](https://codeberg.org/wiktor/ssh-openpgp-auth/src/branch/main/package.nix) which is shared for both projects. I rewrote both expressions to use a `./generic.nix` expression, like upstream's `package.nix`. Since upstream is with good contact with me, I'm fairly sure they won't introduce too much deviation in the future between the requirements for the daemon and the client, so it should be a good approach for the near future.
