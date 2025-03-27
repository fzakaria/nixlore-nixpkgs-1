From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Thu, 27 Mar 2025 00:28:09 +0000
Message-ID: <391455.rc2015170501@nixpkgs.nixlore.dev>
In-Reply-To: <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2015170501
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  buildInputs = [ dpkg ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontStrip = true;
> +
> +  installPhase = ''

its good practice to run the {pre,post}Install hooks incase someone modifies the derivation
```suggestion
  installPhase = ''
    runHook preInstall
```
