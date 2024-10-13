From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Sun, 13 Oct 2024 13:31:19 +0000
Message-ID: <348077.rc1798339602@nixpkgs.nixlore.dev>
In-Reply-To: <348077.rc1798160213@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev> <348077.rc1798160213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#discussion_r1798339602
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -194,9 +194,10 @@ mkCommon type rec {
> [...]
>          in
> +        # We need to use toString so it runs the script in the local repo. The
> +        # script uses BASH_SOURCE to find its output.
>          writeShellScript "update-dotnet-${majorVersion}" ''
> -          pushd pkgs/development/compilers/dotnet
> -          exec ${./update.sh} "${majorVersion}"
> +          exec ${lib.escapeShellArg (toString ./update.sh)} "${majorVersion}"
>          '';

That's much better.  Thanks!
