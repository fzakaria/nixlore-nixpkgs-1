From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 04 Jan 2024 00:25:31 +0000
Message-ID: <276997.rc1441144758@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1439057992@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1439057992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1441144758
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +    desktopItems = [
> +    (makeDesktopItem {
> +      name = finalAttrs.pname;
> +      desktopName = "Maltego";
> +      exec = finalAttrs.meta.mainProgram;
> +      icon = finalAttrs.pname;

I would leave the finalAttrs where appropriate, putting more static data into places like exec `exec = finalAttrs.meta.mainProgram;` just doesn't make sense because you might forget to update them if the binary name ever changes. And meta.mainProgram is excatly for the purpose of keeping the binary name
