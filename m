From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autologin: init at 1.0.0
Date: Sat, 21 Sep 2024 01:33:55 +0000
Message-ID: <340557.rc1769395673@nixpkgs.nixlore.dev>
In-Reply-To: <340557.rc1769387417@nixpkgs.nixlore.dev>
References: <340557@nixpkgs.nixlore.dev> <340557.rc1769387417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340557#discussion_r1769395673
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autologin/package.nix b/pkgs/by-name/au/autologin/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description = "Run a command inside of a new PAM user session";
> +    homepage = "https://sr.ht/~kennylevinsen/autologin";
> +    changelog = "https://git.sr.ht/~kennylevinsen/autologin/refs/${version}";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ beviu ];
> +    mainProgram = "autologin";

(Especially because you wrote `changelog = "... ${version}"`) and someone may accidentally turn this into `lib.version` when migrating to `finalAttrs` pattern (not sure if that will happen though)
