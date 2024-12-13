From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-modules.mod_dnssd: fix patch link
Date: Fri, 13 Dec 2024 13:33:58 +0000
Message-ID: <350409.rc1883944637@nixpkgs.nixlore.dev>
In-Reply-To: <350409.patch.77b9339c6cd0@nixpkgs.nixlore.dev>
References: <350409@nixpkgs.nixlore.dev> <350409.patch.77b9339c6cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350409#discussion_r1883944637
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ apacheHttpd avahi apr ];
>  
>    patches = [ (fetchpatch {
> -    url = "http://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/package-import%40ubuntu.com-20130530193334-kqebiy78q534or5k/portforapache2.4.pat-20130530222510-7tlw5btqchd04edb-3/port-for-apache2.4.patch";
> +    url = "https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/head:/debian/patches/port-for-apache2.4.patch";

```suggestion
    url = "https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/10/debian/patches/port-for-apache2.4.patch";
```
To ensure it doesn't break in the future specify the revision explicitly.
