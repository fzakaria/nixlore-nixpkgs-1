From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emojipick: refactor
Date: Thu, 17 Oct 2024 01:30:33 +0000
Message-ID: <347110.rc1803988881@nixpkgs.nixlore.dev>
In-Reply-To: <347110.rc1796044843@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev> <347110.rc1796044843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110#discussion_r1803988881
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emojipick/package.nix b/pkgs/by-name/em/emojipick/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  dontBuild = true;
> +
> +  strictDeps = true;
> +
> +  # notify-send has to be patched in a bash file
> +  postPatch = ''
> +    substituteInPlace emojipick \
> +      --replace "use_rofi=0" "use_rofi=${builtins.toString (lib.boolToInt emojipick-use-rofi)}" \

I found a similar construction `oz = flag: if flag then 1 else 0;` on some packages that configure environment variables for Makefiles.

Further, I have found many makefiles out there that use 0-as-false-1-as-true  hack/abstraction, since Makefiles work with strings.

I will compile some survey.
