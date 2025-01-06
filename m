From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Mon, 06 Jan 2025 03:39:30 +0000
Message-ID: <309327.rc1903617958@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1903326377@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1903326377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1903617958
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    pname = "olympus-miniinstaller-fhs";
> +    inherit version;
> +    targetPkgs =
> +      pkgs:
> +      (with pkgs; [
> +        icu
> +        openssl
> +        dotnet-runtime # Without this, MiniInstaller will install dotnet itself.

> We can remove `dotnet-runtime` here because it is actually useless. Piton checks the existence of a .NET runtime by looking at a specific location (namely `piton-runtime`) in the game installation dir, which we can do nothing about at this stage. Relevant source code: https://github.com/Popax21/Piton/blob/21c7868d06007f0c5e7d9030a0109fe892df1bf3/apphost/src/main.rs#L118-L128

Piton does check for a system runtime; the code for that is directly above the snippet you linked.
