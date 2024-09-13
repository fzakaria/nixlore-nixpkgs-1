From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clps2c-compiler: init at 1.0.1
Date: Fri, 13 Sep 2024 22:20:53 +0000
Message-ID: <339716.rc1759573825@nixpkgs.nixlore.dev>
In-Reply-To: <339716.rc1745230544@nixpkgs.nixlore.dev>
References: <339716@nixpkgs.nixlore.dev> <339716.rc1745230544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339716#discussion_r1759573825
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -42,7 +42,11 @@ dotnetConfigureHook() {
>          if [[ -n "${keepNugetConfig-}" ]]; then
>              # If we're keeping the existing configs, we'll add _nix everywhere,
>              # in case sources are cleared.
> -            dotnet nuget add source "$nugetSource" -n _nix --configfile "$config"
> +            if grep -q "$nugetSource" "$config"; then

#336824 includes my changes to fix the `sourceRoot` problem.  Given that your hack above worked, I'm hopeful this will too.
