From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Thu, 30 Nov 2023 07:51:35 +0000
Message-ID: <270974.rc1410275085@nixpkgs.nixlore.dev>
In-Reply-To: <270974.patch.463ec8a215dc@nixpkgs.nixlore.dev>
References: <270974@nixpkgs.nixlore.dev> <270974.patch.463ec8a215dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270974#discussion_r1410275085
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -1,51 +1,55 @@
> [...]
> -    substituteInPlace $out/bin/pastebinit --replace "'/etc/pastebin.d" "'$out/etc/pastebin.d"
> +    substituteInPlace $out/bin/pastebinit --subst-var-by "etc" "$out/etc"
> +    installManPage pastebinit.1
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://launchpad.net/pastebinit";
> +    homepage = "https://stgraber.org/category/pastebinit/";

hmm, the manpage still lists https://launchpad.net/pastebinit as homepage - I guess either are as good as the other.
