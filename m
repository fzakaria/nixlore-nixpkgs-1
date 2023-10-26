From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Thu, 26 Oct 2023 16:06:23 +0000
Message-ID: <263308.rc1373413005@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1373394868@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1373394868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1373413005
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -597,6 +597,7 @@ mapAliases ({
>    nix_2_4 = nixVersions.nix_2_4;
>    nix_2_5 = nixVersions.nix_2_5;
>    nix_2_6 = nixVersions.nix_2_6;
> +  nixops = throw "'nixops' has been removed. Please use 'nixops_unstable' for the time being."; # Added 2023-10-26

At a glance, the state format has not changed, so it's OK to keep. I've moved it to `pkgs/by-name` though, because now it definitely has no business being in package-management.
