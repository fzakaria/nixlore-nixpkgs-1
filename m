From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-warp-time: init at 0.8.4
Date: Sat, 09 Nov 2024 18:01:43 +0000
Message-ID: <354046.rc1835480340@nixpkgs.nixlore.dev>
In-Reply-To: <354046.rc1835444542@nixpkgs.nixlore.dev>
References: <354046@nixpkgs.nixlore.dev> <354046.rc1835444542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354046#discussion_r1835480340
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-warp-time/package.nix b/pkgs/by-name/gi/git-warp-time/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  meta = {
> +    description = "Utility to reset filesystem timestamps based on Git history";
> +    longDescription = ''
> +      A CLI utility that resets the timestamps of files in a Git repository
> +      working directory to the exact timestamp of the last commit which
> +      modified each file.
> +    '';

Glad to hear you might get some use out of it. It certainly isn't useful for all workflows and will actually jinx up some build systems, but when you have a use case (e.g. a timestamped based build system with a shared cache or permanent output location and long build times) it's indispensable.

It's been around for 4 years or so with a working flake based partially on your help with other projects. As far as I know there is only one similar tool out there, a shell script with somewhat dubious dependencies and very long run times.
