From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Thu, 14 Nov 2024 11:57:25 +0000
Message-ID: <349654.rc1842099424@nixpkgs.nixlore.dev>
In-Reply-To: <349654.rc1841770067@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.rc1841770067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1842099424
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  vendorHash = "sha256-ZIu0/fue3xi+YVE9GFsVjCNs8t3c3TWH8O0xUzJdim8=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/hashicorp/copywrite/cmd.version=${version}"
> +    "-X github.com/hashicorp/copywrite/cmd.commit=${shortCommitHash}"

Keeping it consistent with the binaries distributed by the authors, it would be expected to have a short commit as `cmd.commit`.

```bash
> ./copywrite --version
copywrite version 0.19.0-6ed520a
```

The `src.rev` will evaluate to `v0.19.0`. If possible, I would like to not introduce variations from the original project binaries, but I don't have strong opinion on this.
