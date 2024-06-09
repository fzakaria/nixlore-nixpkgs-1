From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: init at 1.18.1
Date: Sun, 09 Jun 2024 17:42:07 +0000
Message-ID: <315366.rc1632358680@nixpkgs.nixlore.dev>
In-Reply-To: <315366.patch.a5caaecfaef3@nixpkgs.nixlore.dev>
References: <315366@nixpkgs.nixlore.dev> <315366.patch.a5caaecfaef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315366#discussion_r1632358680
X-GitHub-Login: drupol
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
> +    mv $out/bin/cli $out/bin/nhost

```suggestion
    mv $out/bin/cli $out/bin/${meta.mainProgram}
```
