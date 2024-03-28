From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: init at 2024.001n
Date: Thu, 28 Mar 2024 07:47:05 +0000
Message-ID: <287775.rc1542455640@nixpkgs.nixlore.dev>
In-Reply-To: <287775.rc1541844429@nixpkgs.nixlore.dev>
References: <287775@nixpkgs.nixlore.dev> <287775.rc1541844429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287775#discussion_r1542455640
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = meta.mainProgram;
> +      desktopName = "reMarkable Connection Utility";
> +      comment = meta.description;
> +      icon = "rcu";
> +      exec = meta.mainProgram;

I don't understand why we even have these values then, if we're never allowed to use them… When are we restricting the use of `lib.getExe drv`, because it causes rebuilds after meta changes?
