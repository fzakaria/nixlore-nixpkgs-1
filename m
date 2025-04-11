From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] muvm: init from krun as 0.4.1; libkrunfw: 4.5.1 -> 4.9.0; libkrun: 1.9.8 -> 1.11.2
Date: Fri, 11 Apr 2025 15:54:24 +0000
Message-ID: <397932.rc2039839471@nixpkgs.nixlore.dev>
In-Reply-To: <397932.patch.16263fc6e9e5@nixpkgs.nixlore.dev>
References: <397932@nixpkgs.nixlore.dev> <397932.patch.16263fc6e9e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397932#discussion_r2039839471
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  postPatch =
> +    ''
> +      substituteInPlace crates/muvm/src/guest/bin/muvm-guest.rs \
> +        --replace-fail "/usr/lib/systemd/systemd-udevd" "${systemd}/lib/systemd/systemd-udevd"
> +
> +      substituteInPlace crates/muvm/src/monitor.rs \
> +        --replace-fail "/sbin/sysctl" "${procps}/bin/sysctl"

```suggestion
        --replace-fail "/sbin/sysctl" "${lib.getExe' procps "sysctl"}"
```
