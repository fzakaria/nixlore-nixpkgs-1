From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hplip: fix plugin fetch
Date: Fri, 21 Mar 2025 12:23:41 +0000
Message-ID: <391529.rc2007476177@nixpkgs.nixlore.dev>
In-Reply-To: <391529.rc2007441175@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev> <391529.rc2007441175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529#discussion_r2007476177
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -45,6 +45,10 @@ let
>    plugin = fetchurl {
>      url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
>      hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
> +    curlOptsList = [

I wasn't aware of the mirror, assumed that it's proprietary and only available legally(ish) from HP. Can change that over the weekend.

I feel it would be more useful to override the entire plugin derivation rather than just URL, but access to the original source derivation may also come in handy (e.g. to `:b` it locally in repl and inspect or to override only URL). Might be tricky to (1) expose the source without making it a separate package, (2) don't let it touch the package if built without `withPlugin`. I can try, but I'm not convinced it's worth the complexity.

Technically it's a second (optional) source file of the package – maybe `srcs = [ (current src) ] ++ lib.optional withPlugin (plugin src);` would be the right way to approach it?
