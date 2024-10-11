From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emojipick: refactor
Date: Fri, 11 Oct 2024 01:54:08 +0000
Message-ID: <347110.rc1796320342@nixpkgs.nixlore.dev>
In-Reply-To: <347110.rc1796044843@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev> <347110.rc1796044843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110#discussion_r1796320342
X-GitHub-Login: infinisil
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

Haha fair. I do wonder how worth it is to have such a function in `lib`, would be great if you can show some other places where the function could be applied. If you think it's worth it, it should be a separate PR and include a simple test, see also `lib`'s [PR guidelines](https://github.com/NixOS/nixpkgs/tree/master/lib#pr-guidelines).
