From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 04:09:30 +0000
Message-ID: <304942.rc1569917773@nixpkgs.nixlore.dev>
In-Reply-To: <304942.patch.8ef2b87e00c8@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.patch.8ef2b87e00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1569917773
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

If you make `meta = with lib; {` then you can remove `lib.` from anything below this line.
