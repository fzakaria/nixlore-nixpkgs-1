From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 21:02:42 +0000
Message-ID: <419337.rc2258293143@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258293143
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -5,19 +5,22 @@
> [...]
>    ninja,
>    python3,
> +
> +  # Note: Please use the recommended version for Chromium stable, i.e. from
> +  # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json
> +  version ? "0-unstable-2025-04-28",
> +  rev ? "85cc21e94af590a267c1c7a47020d9b420f8a033",
> +  hash ? "sha256-nc0ls1xKYq80mwPeOQpUI62x7ClBhaXaDGazoXdKFbg=",

Can you please split the override API changes out of the changes to chromium/electron (and their update scripts) in e9e8e8343ecf194ced7769234c1dcbb3e8a30b6a please? At least two commits, possibly more.

Even with `.override` now being possible, the previously used `.overrideAttrs` still works, so you are kinda mashing separate things and changes together into one.

You could probably merge the override API changes into af1e45d0891f4c815ec2ab166921b04ae4abed92 if you want.
