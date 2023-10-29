From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 06:40:48 +0000
Message-ID: <262839.rc1375378064@nixpkgs.nixlore.dev>
In-Reply-To: <262839.patch.c90219633c40@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.patch.c90219633c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375378064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/timeout.nix b/nixos/tests/nixos-test-driver/timeout.nix
> @@ -0,0 +1,18 @@
> [...]
> +  name = "Test that sleep of 6 seconds fails a timeout of 5 seconds";
> +  globalTimeout = 5;
> +
> +  nodes = {
> +    machine = ({ pkgs, ... }: {
> +      environment.systemPackages = [
> +        pkgs.busybox
> +      ];

```suggestion
```

Don't we have `sleep` from `coreutils`?
