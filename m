From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 11:30:37 +0000
Message-ID: <419487.rc2166489346@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2166489346
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +    substituteInPlace common/constants/constants.py resource/server/timekpr.conf \
> +      --replace-quiet /usr/share/sounds/freedesktop ${lib.escapeShellArg sound-theme-freedesktop}/share/sounds \
> +      --replace-quiet /usr/share/timekpr "$out"/share/timekpr \
> +      --replace-quiet /usr/share/locale "$out"/share/locale
> +
> +    # In timekpra nix package, the original file name `timekpra` is renamed to `...timekpra-wrapped-wrapped-wrapped` because `makeCWrapper` was used 3 times.
> +    substituteInPlace client/admin/adminprocessor.py \
> +      --replace-quiet '"/timekpra" in ' '"/...timekpra-wrapped-wrapped-wrapped" in '

We usually prefer `--replace-fail`. Was there a particular reason to use `--replace-quiet`?

The advantage of `--replace-fail` is that if the file ever changes such that nothing is matched by the substitution, the build will fail and we will notice.

Generally I'd only use `--replace-quiet` in niche scenarios where a particular string is being replaced in a lot of files, without really caring whether each file actually has the string.

Here you're explicitly listing the files; so if the string isn't found then we need to know, so we can fix it :slightly_smiling_face:
