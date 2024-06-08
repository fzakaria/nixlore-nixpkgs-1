From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexxy: init at 0-unstable-2024-02-24
Date: Sat, 08 Jun 2024 10:05:12 +0000
Message-ID: <318012.rc1632009205@nixpkgs.nixlore.dev>
In-Reply-To: <318012.rc1632002508@nixpkgs.nixlore.dev>
References: <318012@nixpkgs.nixlore.dev> <318012.rc1632002508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318012#discussion_r1632009205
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

This should work:
```nix
passthru.updateScript = nix-update-script { extraArgs = [ "--version" "branch" ]; };
```

---
> If it does not work on your machine, why do you mention it?

Not sure what you mean by "mention it".

I [mention][1] `unstableGitUpdater` because the author originally use `gitUpdater` which does not work because this program lacks tags.

Then, I notice that `vendorHash` is used.  So I mention `nix-update-script` as a potential replacement because I know it supports unstable version update and `vendorHash` update.

However, my local test with `nix-update-script` does not work, which I mention in the hope of others chiming in to help.

[1]: https://github.com/NixOS/nixpkgs/pull/318012#discussion_r1631891656
