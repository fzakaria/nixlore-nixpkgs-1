From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Fri, 17 Jan 2025 11:30:30 +0000
Message-ID: <369259.rc1920059583@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1920059583
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -0,0 +1,15 @@
> [...]
> +buildFHSEnv {
> +  pname = "umu-launcher";
> +  inherit (umu-launcher-unwrapped) version meta;
> +
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ];
> +
> +  executableName = "umu-run";
> +  runScript = "${umu-launcher-unwrapped}/bin/umu-run";

```suggestion
  runScript = lib.getExe umu-launcher-unwrapped;
```
