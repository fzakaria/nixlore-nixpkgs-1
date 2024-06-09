From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: init at 1.18.1
Date: Sun, 09 Jun 2024 23:52:16 +0000
Message-ID: <315366.rc1632434387@nixpkgs.nixlore.dev>
In-Reply-To: <315366.rc1632386163@nixpkgs.nixlore.dev>
References: <315366@nixpkgs.nixlore.dev> <315366.rc1632386163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315366#discussion_r1632434387
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.Version=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/${meta.mainProgram}

Thank you for your reply! As I understand it, the key is to minimize the rebuilds caused by changes to non-critical parts as much as possible. I will open another PR to fix this issue.
