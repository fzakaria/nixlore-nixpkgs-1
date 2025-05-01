From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.6.1 -> 3.8.6
Date: Thu, 01 May 2025 20:59:25 +0000
Message-ID: <403308.rc2070802343@nixpkgs.nixlore.dev>
In-Reply-To: <403308.patch.5c22abdcc1e4@nixpkgs.nixlore.dev>
References: <403308@nixpkgs.nixlore.dev> <403308.patch.5c22abdcc1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403308#discussion_r2070802343
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -44,6 +52,8 @@ buildDotnetModule {
>      mv $out/bin/Rnwood.Smtp4dev $out/bin/smtp4dev
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
  };
```

to exclude dev releases like https://github.com/rnwood/smtp4dev/releases/tag/3.8.7-ci20250501101
