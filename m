From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Tue, 02 Apr 2024 17:58:00 +0000
Message-ID: <299926.rc1548328198@nixpkgs.nixlore.dev>
In-Reply-To: <299926.patch.001cd48928bf@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev> <299926.patch.001cd48928bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#discussion_r1548328198
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -8,15 +8,12 @@ let
> [...]
> -    done < "${configfile}"
> -    echo "}" >> $out
> -  '').outPath;
> +  readConfig = configfile:
> +    lib.strings.parseLinuxConfig {
> +      # IFD could happen in `builtins.readFile`
> +      configText = builtins.readFile configfile;
> +      relaxed = true;

Why?
