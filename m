From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Tue, 05 Aug 2025 16:48:32 +0000
Message-ID: <409851.rc2254836738@nixpkgs.nixlore.dev>
In-Reply-To: <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2254836738
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8197,6 +8197,44 @@ with pkgs;
>        null;
>  
>    # We can choose:
> +  ccChooser =
> +    platform: pkgs: fallback:

Rename to make this more self-explanatory.
```suggestion
    targetPlatform: hostPkgs: fallback:
```
- `pkgs.ccChooser (pkgs.stdenv.targetPlatform) pkgs null` (where pkgs is what the returned CC targets)

or

```suggestion
    hostPlatform: buildPkgs: fallback:
```
- `pkgs.ccChooser (pkgs.stdenv.hostPlatform) pkgs.buildPackages null` (where pkgs is what the returned CC will be running on)
