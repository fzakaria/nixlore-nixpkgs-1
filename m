From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Mon, 23 Jun 2025 02:15:00 +0000
Message-ID: <418861.rc2160602518@nixpkgs.nixlore.dev>
In-Reply-To: <418861.rc2160263297@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev> <418861.rc2160263297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#discussion_r2160602518
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplz/package.nix b/pkgs/by-name/ht/httplz/package.nix
> @@ -11,16 +11,17 @@
> [...]
> +    repo = "http";
> +    rev = "v${version}";
> +    hash = "sha256-qinhdpm9eaTdpUk4ZZLaH1D/CZ22k4RisHu8clZCEGo=";
>    };
>  
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-DXSHaiiIRdyrlX4UYPFD3aTAv65k3x/PU2VW047odH0=";
> +  cargoPatches = [ ./cargo-lock.patch ];

Try this?

> Setting cargoLock.lockFile or cargoLock.lockFileContents will not automatically add a Cargo.lock file to src. A straightforward solution is to use:

```nix
{
  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';
}
```
