From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Sat, 08 Mar 2025 01:15:22 +0000
Message-ID: <386768.rc1985907914@nixpkgs.nixlore.dev>
In-Reply-To: <386768.rc1979494536@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.rc1979494536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1985907914
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -110,6 +96,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        lz4
> +        lzfse
> +        lzop
> +        sasquatch
> +        srec2bin
> +        gnutar
> +        sleuthkit
> +        unrar

Ok, let's say we don't want to diverge from upstream and ship the full package including all potentially unfree dependencies by default. I still think it would be valuable to at least have the option to explicitly opt out of unfree dependencies, especially since unfree packages and their dependents are not built by hydra afaik. So, we could keep the `enableUnfree` argument, default it to `true`, so you actually get the full package with `binwalk` (and potentially an eval error if you don't allow unfree packages) and at the same time have a `binwalk-no-unfree` or `binwalk-free` alias (or something similar) which sets `enableUnfree` to `false`. Looking at `pkgs/top-level/all-packages.nix` there are some other packages doing exactly that (e.g. `p7zip`, `logstash7` and `drone`). This way you couldn't easily use an "incomplete" version of the program by accident.
