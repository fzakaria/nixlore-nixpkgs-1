From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 08:08:56 +0000
Message-ID: <413765.rc2131726364@nixpkgs.nixlore.dev>
In-Reply-To: <413765.rc2131702234@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev> <413765.rc2131702234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#discussion_r2131726364
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio-plugins/package.nix b/pkgs/by-name/sq/sqlitestudio-plugins/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Official plugins for SQLiteStudio, a free, open source, multi-platform SQLite database manager";
> +    homepage = "https://sqlitestudio.pl/";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.linux;
> +    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
> +    maintainers = with lib.maintainers; [ asterismono ];
> +  };

(I didn’t know that gpl3 was deprecated before — thanks for pointing that out!)

Should this be `gpl3Plus` instead?

```
This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.
```
 [SQLiteStudio LICENSE](https://github.com/pawelsalawa/sqlitestudio?tab=License-1-ov-file#:~:text=This%20program%20is%20free%20software%3A%20you%20can%20redistribute%20it%20and/or%20modify%0A%20%20%20%20it%20under%20the%20terms%20of%20the%20GNU%20General%20Public%20License%20as%20published%20by%0A%20%20%20%20the%20Free%20Software%20Foundation%2C%20either%20version%203%20of%20the%20License%2C%20or%0A%20%20%20%20(at%20your%20option)%20any%20later%20version.)

[Ref](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206)

Or should I contact the upstream package author first, as stated in the guideline `the packager should always ask the author.` found [here](https://github.com/NixOS/nixpkgs/issues/304000)?
