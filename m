From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 12:22:36 +0000
Message-ID: <418255.rc2236180619@nixpkgs.nixlore.dev>
In-Reply-To: <418255.patch.0afdb39253be@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.patch.0afdb39253be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236180619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -388,7 +390,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      libxcrypt
> -    libcap
> +    (if withPam then libcap else libcap.override { usePam = false; })

Why not?
```suggestion
    (libcap.override { usePam = !withPam; })
```
