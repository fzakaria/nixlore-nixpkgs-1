From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Sun, 14 Jul 2024 15:09:54 +0000
Message-ID: <314820.rc1677153580@nixpkgs.nixlore.dev>
In-Reply-To: <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1677153580
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -26,6 +27,10 @@ let
>    # https://github.com/stalwartlabs/mail-server/issues/407
>    rocksdb = rocksdb_8_11;
>    version = "0.8.5";
> +  webadmin = fetchurl {
> +    url = "https://github.com/stalwartlabs/webadmin/releases/download/v0.1.8/webadmin.zip";

Not sure how that works out in combination with the update script. Was there a reason that you opted against a separate package with its own file, attr and update script? Currently it will not be covered by the update script and someone has to manually do that besides the package is updated by r-ryantm.

I have something similar like that I may personal nix configuration but opted against upstreaming it, as i was not (yet) sure if just providing the binary release is intended.

Not sure how others opinion is about that, I personally would drop that into a sepat package.
In my config I also opted in providing it as not $out output as it should not go into systemPackages. Not saying that any of this should be made, just my thoughts about the web admin situation.
