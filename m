From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: update to git HEAD and fix build
Date: Sat, 07 Jun 2025 05:57:46 +0000
Message-ID: <414270.rc2133433449@nixpkgs.nixlore.dev>
In-Reply-To: <414270.patch.b119dcca69b0@nixpkgs.nixlore.dev>
References: <414270@nixpkgs.nixlore.dev> <414270.patch.b119dcca69b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414270#discussion_r2133433449
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -28,26 +28,33 @@
> [...]
>  in
>  
>  stdenv.mkDerivation rec {
>    pname = "tic-80";
> -  version = "${major}.${minor}.${revision}";
> +  # use an untagged version until the next tag one; we want
> +  # 'PREFER_SYSTEM_LIBRARIES', and without it tic-80 won't build
> +  version = "2025-05-26";

```suggestion
  version = "1.1-unstable-2025-05-26";
```
