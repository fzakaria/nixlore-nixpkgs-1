From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] invidious: 0.20.1-unstable-2024-04-10 -> 2.20240427
Date: Wed, 01 May 2024 22:09:34 +0000
Message-ID: <307083.rc1586876897@nixpkgs.nixlore.dev>
In-Reply-To: <307083.rc1584711167@nixpkgs.nixlore.dev>
References: <307083@nixpkgs.nixlore.dev> <307083.rc1584711167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307083#discussion_r1586876897
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -23,7 +34,8 @@ crystal.buildCrystalPackage rec {
>      owner = "iv-org";
>      repo = pname;
>      fetchSubmodules = true;
> -    inherit (versions.invidious) rev hash;
> +    rev = if versions.invidious ? rev then versions.invidious.rev else "v${version}";

oh yeah that'd work too, thanks! feel free to apply that patch yourself as it's on your branch anyway :) (without the leading `if` of course)
