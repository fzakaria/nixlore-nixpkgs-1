From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syzkaller: init at 0-unstable-2024-01-09
Date: Sat, 11 Jan 2025 09:11:18 +0000
Message-ID: <372671.rc1911944204@nixpkgs.nixlore.dev>
In-Reply-To: <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev> <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671#discussion_r1911944204
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  dontInstall = true;
> +
> +  meta = {
> +    description = "Unsupervised, coverage-guided kernel fuzzer";
> +    homepage = "https://github.com/google/syzkaller";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.msanft ];
> +    platforms = lib.platforms.linux;

`syz-manager` seems like the main program to me from reading [syzkaller/docs/usage.md](https://github.com/google/syzkaller/blob/master/docs/usage.md)

```suggestion
    platforms = lib.platforms.linux;
    mainProgram = "syz-manager";
```
