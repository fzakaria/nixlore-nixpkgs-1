From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] libuv: expose 'toDisable' from nix
Date: Sun, 12 Nov 2023 16:11:26 +0000
Message-ID: <266241.rc1390439389@nixpkgs.nixlore.dev>
In-Reply-To: <266241.rc1389752221@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev> <266241.rc1389752221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241#discussion_r1390439389
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.46.0";
>    pname = "libuv";
>  
> +  __structuredAttrs = true;

it's sad we can't use __structuredAttrs after all these years. passthru would be fine here but I would prefer if we could enable __structuredAttrs. So maybe let's wait for after the release and then:
- see if people with the knowhow can actually confirm it's ok
- alternatively merge and fix whatever needs fixing or revert if too painful 

I've enabled _structuredAttrs in the lua ecosystem without anyone complaining so I am tempted to think __structuredAttrs  could work here too without problem.
