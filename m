From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Fri, 16 Feb 2024 23:29:21 +0000
Message-ID: <288149.rc1493073326@nixpkgs.nixlore.dev>
In-Reply-To: <288149.rc1492636641@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev> <288149.rc1492636641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#discussion_r1493073326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1081,6 +1081,7 @@ mapAliases ({
>    trezor_agent = trezor-agent; # Added 2024-01-07
>    trustedGrub = throw "trustedGrub has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
>    trustedGrub-for-HP = throw "trustedGrub-for-HP has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
> +  turbogit = throw "turbogit has been removed, as it depends on old version of libgit2 that got removed"; # Added 2024-02-11

The [4.0.0](https://github.com/b4nst/turbogit/releases/tag/v4.0.0) release was over 1.5 years ago and the [5.0.0](https://github.com/b4nst/turbogit/releases/tag/v5.0.0) was almost a year ago. The package also didn't [receive much activity since December 2021](https://github.com/NixOS/nixpkgs/issues?q=sort%3Aupdated-desc+turbogit) except treewide changes like this one and could be considered a smaller burden for libraries like libgit2.

I don't think moving this to another PR will change anything about this and just prolong that we remove old libgit2 versions. We could just remove the pinned libgit2 version and mark the package broken but that would also just delay the inevitable.

I tried updating the package to a newer version but that wasn't straight forward and I gave up after 40 minutes.
