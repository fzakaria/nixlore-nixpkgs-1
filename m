From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.38 -> 4.41
Date: Fri, 25 Oct 2024 18:17:05 +0000
Message-ID: <343981.rc1817170141@nixpkgs.nixlore.dev>
In-Reply-To: <343981.rc1817111438@nixpkgs.nixlore.dev>
References: <343981@nixpkgs.nixlore.dev> <343981.rc1817111438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343981#discussion_r1817170141
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
> @@ -1,22 +1,23 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/SoftEtherVPN/SoftEtherVPN_Stable/releases/download/v${version}-${build}-rtm/softether-src-v${version}-${build}-rtm.tar.gz";
> -    sha256 = "0d8zahi9lkv72jh8yj66pwrsi4451vk113d3khzrzgbic6s2i0g6";
> +  src = fetchFromGitHub {
> +    owner = "SoftEtherVPN";
> +    repo = "SoftEtherVPN_Stable";
> +    rev = "v4.41-9782-beta";

It should be whatever version upstream says it is. Sometimes we'll diverge for non-tagged versions. But it makes it easier to have an updater script when the version matches.
