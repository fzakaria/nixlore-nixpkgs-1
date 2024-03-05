From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Tue, 05 Mar 2024 00:31:01 +0000
Message-ID: <292863.rc1511976178@nixpkgs.nixlore.dev>
In-Reply-To: <292863.patch.e33a3e4c7aad@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev> <292863.patch.e33a3e4c7aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#discussion_r1511976178
X-GitHub-Login: lolbinarycat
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

over-interpolation of pname is discouraged.
