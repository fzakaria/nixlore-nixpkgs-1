From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Fri, 23 Aug 2024 17:23:08 +0000
Message-ID: <336611.rc1729294720@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727745127@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727745127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1729294720
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -52,7 +52,26 @@ lib.makeOverridable(
> [...]
> +              done
> +            }
> +
> +            traverseRename
> +          '';
>            installPhase = ''
> +            runHook preInstall
> +

Could we:

- put this in `unpackPhase`
- give it a more specific name like `unescapeNupkgPaths`
- make the replacement logic more robust

I'm thinking something like:

`(e=${e/\\/\\\\} && echo -e ${e//%/\\x})`

It's only really old versions of the nuget client (before https://github.com/NuGet/NuGet.Client/pull/1855) that escaped the files like this, but the client still supports unescaping them, so we should too, when pulling binary packages.  We also unpack .nupkg files in other places, but they will all be packed with recent versions of the client.

Even with recent tools, filenames will be mangled if you intentionally put a file like `foo%2B` in a package.
