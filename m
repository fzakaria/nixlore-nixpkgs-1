From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 15:15:06 +0000
Message-ID: <304942.rc1570955305@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569917773@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569917773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570955305
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednafen-server/package.nix b/pkgs/by-name/me/mednafen-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  postInstall = ''
> +    install -m 644 -Dt $out/share/mednafen-server standard.conf
> +  '';
> +
> +  meta = {

That last one is about overuse of `with`. In this case, I wouldn't consider using `with lib;` for assigning values in `meta` to be an overuse.
