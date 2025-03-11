From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sioyek: 2.0.0-unstable-2025-02-20 -> 2.0.0-unstable-2025-03-11; replace nix-update
Date: Tue, 11 Mar 2025 18:35:46 +0000
Message-ID: <388866.rc1989923075@nixpkgs.nixlore.dev>
In-Reply-To: <388866.rc1988921845@nixpkgs.nixlore.dev>
References: <388866@nixpkgs.nixlore.dev> <388866.rc1988921845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388866#discussion_r1989923075
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
> @@ -74,12 +74,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  };
> +  # keep disabled until https://github.com/Mic92/nix-update/issues/321 is fixed
> +  # passthru.updateScript = nix-update-script {
> +  #   extraArgs = [
> +  #     "--version"
> +  #     "branch=development"
> +  #   ];
> +  # };

Thanks for the tip, didn't know this existed. 

https://github.com/NixOS/nixpkgs/blob/0d534853a55b5d02a4ababa1d71921ce8f0aee4c/pkgs/common-updater/unstable-updater.nix#L10-L24

For those trying to test locally:

```bash
nix-shell -I maintainers/scripts/update.nix --argstr package sioyek
```

```text
this derivation will be built:
  /nix/store/wcrpnkvid769swfyhhbrmmpjkh3yc5pq-packages.json.drv
building '/nix/store/wcrpnkvid769swfyhhbrmmpjkh3yc5pq-packages.json.drv'...

Going to be running update for following packages:
 - sioyek-2.0.0-unstable-2025-03-08

Press Enter key to continue...

Running update for:
 - sioyek-2.0.0-unstable-2025-03-08: UPDATING ...
 - sioyek-2.0.0-unstable-2025-03-08: DONE.

Packages updated!
```

Not sure if I should set `tagFormat`, seems relatively few packages do this and it works without it.

I assume like `nix-update` this still works with the merge bot?
