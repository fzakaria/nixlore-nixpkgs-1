From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 06 Mar 2024 21:17:40 +0000
Message-ID: <293058.rc1515165952@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1512969975@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1512969975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515165952
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An OpenXR streaming application to a standalone headset";
> +    homepage = "https://github.com/Meumeu/WiVRn/";
> +    changelog = "https://github.com/Meumeu/WiVRn/releases/tag/v${version}";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ passivelemon ];
> +    platforms = [ "x86_64-linux" ];

OK. The general convention is that we include in `meta.platforms` all platforms supported upstream/all platforms the package potentially could be built for, and then optionally mark the broken ones with `meta.broken` or `meta.badPlatforms`
