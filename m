From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legcord: init at 1.0.0, armcord: remove, add throw with migration details
Date: Fri, 11 Oct 2024 20:46:44 +0000
Message-ID: <347971.rc1797410113@nixpkgs.nixlore.dev>
In-Reply-To: <347971.rc1797380941@nixpkgs.nixlore.dev>
References: <347971@nixpkgs.nixlore.dev> <347971.rc1797380941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347971#discussion_r1797410113
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -127,6 +127,7 @@ mapAliases {
>    archiveopteryx = throw "archiveopteryx depended on an unsupported version of OpenSSL and was unmaintained"; # Added 2024-01-03
>    ardour_6 = throw "ardour_6 has been removed in favor of newer versions"; # Added 2023-10-13
>    aria = aria2; # Added 2024-03-26
> +  armcord = legcord; # Added 2024-10-11

@emilazy If the throw looks good, I will work on making the backport for this as I am not 100% sure the auto-backport will function (the build for 24.05 goes from packages instead of source, so the file is very different). 

Do we also need to remove the package from older than 24.05 given the legal aspect?
