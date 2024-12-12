From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix build for macOS
Date: Thu, 12 Dec 2024 10:11:06 +0000
Message-ID: <363327.rc1881774385@nixpkgs.nixlore.dev>
In-Reply-To: <363327.patch.900e2525d7b5@nixpkgs.nixlore.dev>
References: <363327@nixpkgs.nixlore.dev> <363327.patch.900e2525d7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363327#discussion_r1881774385
X-GitHub-Login: Aleksanaa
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

```suggestion
  # Rename application for macOS as lowercase binary
```

(Also why is this needed?)
