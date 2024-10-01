From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inochi-session: 0.8.4 -> 0.8.7, fix aarch64-linux; inochi-creator: 0.8.5 -> 0.8.6
Date: Tue, 01 Oct 2024 16:00:50 +0000
Message-ID: <345646.rc1783128465@nixpkgs.nixlore.dev>
In-Reply-To: <345646.patch.02583b3274e8@nixpkgs.nixlore.dev>
References: <345646@nixpkgs.nixlore.dev> <345646.patch.02583b3274e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345646#discussion_r1783128465
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
> @@ -99,6 +100,7 @@ buildDubPackage (
>        . gentl.sh
>  
>        # Use the fake git to generate version info
> +      dub build --config=update-version
>        dub build --skip-registry=all --compiler=ldc2 --build=release --config=meta

```suggestion
      dub build --skip-registry=all --compiler=ldc2 --build=release --config=update-version
```
The meta task is no longer necessary, it's windows-only logic.
