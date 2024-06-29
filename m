From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Sat, 29 Jun 2024 12:12:26 +0000
Message-ID: <294971.rc1659800052@nixpkgs.nixlore.dev>
In-Reply-To: <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev> <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971#discussion_r1659800052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -94,6 +96,7 @@
>  
>    firefox-esr-115 = buildMozillaMach rec {
>      pname = "firefox-esr-115";
> +    binaryName = "firefox-esr";

There is a short time when two ESR versions will overlap. Would be good to disambiguate them through their major version.
