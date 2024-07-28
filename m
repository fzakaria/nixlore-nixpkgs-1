From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: fix substitution of executable
Date: Sun, 28 Jul 2024 23:11:32 +0000
Message-ID: <330737.rc1694355615@nixpkgs.nixlore.dev>
In-Reply-To: <330737.patch.0b62c871caac@nixpkgs.nixlore.dev>
References: <330737@nixpkgs.nixlore.dev> <330737.patch.0b62c871caac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330737#discussion_r1694355615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
> @@ -38,7 +38,7 @@
>      # thus is the full /nix/store/[..] path. To avoid breaking PWAs with each
>      # update, rely on `floorp` being in $PATH, as before.
>      substituteInPlace floorp/browser/base/content/modules/ssb/LinuxSupport.mjs \
> -      --replace-fail 'Services.dirsvc.get("XREExeF",Ci.nsIFile).path' floorp
> +      --replace-fail 'Services.dirsvc.get("XREExeF",Ci.nsIFile).path' 'floorp'

If you want the quotes, you need to quote them. Otherwise bash eats them.
