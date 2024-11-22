From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 22 Nov 2024 22:07:11 +0000
Message-ID: <309327.rc1854782943@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1853479785@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1853479785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1854782943
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  phome = "$out/lib/${pname}";
> +  nfd = lua51Packages.nfd;
> +in
> +buildDotnetModule rec {
> +  inherit pname;
> +
> +  # FIXME: I made up this version number.
> +  version = "24.07.06.02";

I see, I saw the comment and didn't dig too far. There are no tags in the repo.

The gha page you linked appears to be a mirror of the azure pipeline, version numbers are defined here as `$(Date:yy.MM.dd)$(Rev:.rr)`:
https://github.com/EverestAPI/Olympus/blob/3ab5d063bb3eef815dbf6bb76e0d225af5f814be/azure-pipelines.yml#L56
The `$(Rev:.rr)` seems to mean "the nth daily run, padded to two digits" (https://learn.microsoft.com/en-us/azure/devops/pipelines/process/run-number?view=azure-devops).

The comment should probably be updated with information on how to source the correct version number.
