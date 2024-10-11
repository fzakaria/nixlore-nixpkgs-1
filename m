From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emojipick: refactor
Date: Fri, 11 Oct 2024 01:32:29 +0000
Message-ID: <347110.rc1796299774@nixpkgs.nixlore.dev>
In-Reply-To: <347110.rc1796044843@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev> <347110.rc1796044843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110#discussion_r1796299774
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

"Converting true to 1 and false to nothing" remembers me that [Javascript madness](https://gist.github.com/JakeSidSmith/e38f661a7231a912d2d2d380352664da) things.
Plus the less than stellar Bash pitfalls, I think this is not a good idea.
