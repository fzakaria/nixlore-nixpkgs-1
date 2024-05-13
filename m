From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Mon, 13 May 2024 02:05:03 +0000
Message-ID: <310664.rc1597793211@nixpkgs.nixlore.dev>
In-Reply-To: <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1597793211
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -154,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = gitUpdater {
    rev-prefix = "v";
  };
```
