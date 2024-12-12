From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix build for macOS
Date: Thu, 12 Dec 2024 10:16:54 +0000
Message-ID: <363327.rc1881783498@nixpkgs.nixlore.dev>
In-Reply-To: <363327.rc1881774385@nixpkgs.nixlore.dev>
References: <363327@nixpkgs.nixlore.dev> <363327.rc1881774385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363327#discussion_r1881783498
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -52,23 +51,30 @@ stdenv.mkDerivation {
> [...]
> +        --fish <($out/bin/${appname} --completion fish)
>    ''
>    # Create a lowercase symlink for Linux
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
>      ln -s $out/bin/${appname} $out/bin/${pname}
>    ''
> -  # Wrap application for macOS as lowercase binary
> +  # Remame application for macOS as lowercase binary

Thank you for your typo fix!

> (Also why is this needed?)

I'm not sure. In the original package, there was a step to create a lowercase binary. I was just trying to mimic that again. ️🤷🏻

Also, I don't know why no `.app` file falls out of the build process... Does anyone have experience with Darwin builds on NixOS?
