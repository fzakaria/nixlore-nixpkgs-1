From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sat, 05 Jul 2025 14:26:44 +0000
Message-ID: <419604.rc2187327706@nixpkgs.nixlore.dev>
In-Reply-To: <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev> <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#discussion_r2187327706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,60 +1,188 @@
> [...]
> -      ];
> -    in
> -    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
> +    env.CGO_ENABLED = 0;
> +
> +    ldflags = [
> +      "-s"
> +      "-w"

```suggestion
      "-s"
```
It seems that `-w` is now redundant: https://tip.golang.org/doc/go1.22#linker
