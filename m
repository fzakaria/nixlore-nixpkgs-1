From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Sun, 04 Jan 2026 05:47:54 +0000
Message-ID: <346922.c3707761083@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3707761083
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `login.defs(5)`:

> ### `UMASK` (number)
>
> The file mode creation mask is initialized to this value. If not specified, the mask will be initialized to 022.
>
> `useradd` and `newusers` use this mask to set the mode of the home directory they create if `HOME_MODE` is not set.
>
> It is also used by `pam_umask` as the default umask value.

In NixOS, `HOME_MODE` is _not_ set. It isn't even a documented option under `security.loginDefs.settings`. But there's a hint in the [`UMASK` option](https://github.com/NixOS/nixpkgs/blob/e8b9d879ce13b37915bf3b7988976fdbbfe45c9c/nixos/modules/programs/shadow.nix#L141) definition: `# Ensure privacy for newly created home directories` when setting the default to `077`.

So, we can clean up the mess and avoid breaking anything by doing this:

1. Add a `security.loginDefs.settings.HOME_MODE` option.
2. Default `HOME_MODE` to `077`, matching the current default for new home directories.
3. Default `UMASK` to `022`, matching the current effective default for the file mode creation mask.
4. Enable `pam_umask` by default, having no effect unless the user changes their `UMASK` setting from the default.

Then, we can have a separate discussion about changing the `UMASK` default to `077`. But since that won't be blocking any bug fixes, I doubt it will be a priority.

[EDIT] I guess if someone manually enabled `pam_umask` and wants `077`, then step (3) would be a breaking change for them. Or if someone configured `UMASK` expecting it to apply to new home directories, but did not configure `HOME_MODE`, then step (2) would be a breaking change. I think these are small enough edge cases, but we should make a breaking changes announcement.
