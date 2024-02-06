From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: init at 4.10.0-2.24102.11
Date: Tue, 06 Feb 2024 17:31:14 +0000
Message-ID: <285645.rc1480309310@nixpkgs.nixlore.dev>
In-Reply-To: <285645.rc1480218989@nixpkgs.nixlore.dev>
References: <285645@nixpkgs.nixlore.dev> <285645.rc1480218989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285645#discussion_r1480309310
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rev = "VSCode-CSharp-${vsVersion}";
> +    hash = "sha256-pTZ8cEqDupfZn6SfVd38mJnDEABvXW1S3xaRd0LryoY=";
> +  };
> +
> +  # versioned independently from vscode-csharp
> +  # "roslyn" in here:
> +  # https://github.com/dotnet/vscode-csharp/blob/main/package.json
> +  version = "4.10.0-1.24069.13";

The prefix of this version should match the one defined in [roslyn repo here](https://github.com/dotnet/roslyn/blob/2fe96bca1092f880e91eea6eb17ea3487d89309a/eng/Versions.props#L8). I don't think the other version parts are present in the roslyn repo though. So the above version is not fully present in the source. Also there are no tags containing this version.

I choose to follow the more specific version from vscode-csharp repo because those are the official releases and those are the versions that other users (non-nix) will see when downloading via nuget for example [(like here)](https://github.com/jmederosalvarado/roslyn.nvim).

We could go with just the version from roslyn repo, but the problem is that there may be bugs and fixes without bumping `4.10.0-1` on the roslyn repo which would result in a need to update `4.10.0-1` to... `4.10.0-1` here so wanted to avoid that.
