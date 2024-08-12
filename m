From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Mon, 12 Aug 2024 11:56:23 +0000
Message-ID: <323381.rc1713620720@nixpkgs.nixlore.dev>
In-Reply-To: <323381.patch.671664343de6@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.patch.671664343de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1713620720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -1,67 +1,58 @@
> [...]
> -    mv usr $out
> +  gitHashes = {
> +    window_size = "sha256-XelNtp7tpZ91QCEcvewVphNUtgQX7xrp5QP0oFo6DgM=";
> +  };
>  
> -    runHook postInstall
> -  '';
> +  extraWrapProgramArgs = "--prefix PATH : ${lib.makeBinPath runtimeBinDependencies}";

```suggestion
  extraWrapProgramArgs = "--prefix PATH : ${lib.makeBinPath [ quickemu zenity ]}";
```
