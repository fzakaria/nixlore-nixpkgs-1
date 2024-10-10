From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emojipick: refactor
Date: Thu, 10 Oct 2024 20:16:11 +0000
Message-ID: <347110.rc1796044843@nixpkgs.nixlore.dev>
In-Reply-To: <347110.patch.52a49df3369e@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev> <347110.patch.52a49df3369e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110#discussion_r1796044843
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

Looking at the script, it sounds like this should work for all options:

```suggestion
      --replace "use_rofi=0" "use_rofi=${toString emojipick-use-rofi}" \
```

This is because `toString` turns `true` to `"1"` and `false` to `""`, which is treated the same as `"0"` by emojipick.

Then there's no need for the new `lib` function
