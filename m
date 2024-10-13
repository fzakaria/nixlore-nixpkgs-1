From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add darwin support
Date: Sun, 13 Oct 2024 09:45:29 +0000
Message-ID: <348165.rc1798206609@nixpkgs.nixlore.dev>
In-Reply-To: <348165.rc1798132902@nixpkgs.nixlore.dev>
References: <348165@nixpkgs.nixlore.dev> <348165.rc1798132902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348165#discussion_r1798206609
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix
> @@ -0,0 +1,53 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    updateScript.command = [ ./update.sh ];
> +  };
> +
> +  meta = {

It doesn't seem to work if you make a symlink, some sort of GPU driver issue
