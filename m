From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 11:45:39 +0000
Message-ID: <340059.rc1746986833@nixpkgs.nixlore.dev>
In-Reply-To: <340059.patch.56fc3d749cb4@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev> <340059.patch.56fc3d749cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#discussion_r1746986833
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -1,9 +1,12 @@
>  {
>    lts ? false,
>    version,
> +  rev ? null,
> +  srcOverride ? null,

To achieve something similar with different intentions, I used this pattern in ffmpeg:

https://github.com/NixOS/nixpkgs/blob/5a24308c384447887fe59453dd23b5cb09079593/pkgs/development/libraries/ffmpeg/generic.nix#L3-L11

I find it quite a bit more idiomatic and simple.
