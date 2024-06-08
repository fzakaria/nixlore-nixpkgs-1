From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexxy: init at 0-unstable-2024-02-24
Date: Sat, 08 Jun 2024 09:49:17 +0000
Message-ID: <318012.rc1632002508@nixpkgs.nixlore.dev>
In-Reply-To: <318012.patch.682708ace946@nixpkgs.nixlore.dev>
References: <318012@nixpkgs.nixlore.dev> <318012.patch.682708ace946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318012#discussion_r1632002508
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexxy/package.nix b/pkgs/by-name/he/hexxy/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-qkBpSVLWZPRgS9bqOVUWHpyj8z/nheQJON3vJOwPUj4=";
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

I just find that `unstableGitUpdater` cannot handle `vendorHash`.

`nix-update-script` supports `vendorHash`.  However, it does not work on my machine with this:

```nix
passthru.updateScript = nix-update-script { extraArgs = [ "--version" "unstable" ]; };
```
