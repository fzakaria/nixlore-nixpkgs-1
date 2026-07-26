From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Passwordless user sudo broken
Date: Sun, 26 Jul 2026 12:48:46 +0000
Message-ID: <380625.c5083539082@nixpkgs.nixlore.dev>
In-Reply-To: <380625@nixpkgs.nixlore.dev>
References: <380625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380625#issuecomment-5083539082
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar issues with GNOME and through trial-and-error figured out which PAM service needed to be changed rather than overwriting deeply into the module definition. These are just the relevant attrs from my working config snippet, adapt to your own config's structure:
```nix
{
  ...
}:
{
  # This sets an empty password (rather than an invalid/locked password if it were unset).
  users.users.my_user.password = "";
  # This allows polkit things (`pkexec`) to automatically handle empty passwords.
  # That includes programs self-elevating (`run0`, `gparted`?), GDM login,
  # password-protected GNOME settings (users, system, etc.), and most other programs
  security.pam.services.polkit-1.allowNullPassword = true;
  # This allows `su` and `sudo` to handle empty passwords.
  # It does not prompt to press enter because the empty password is tried automatically (`try_first_pass` I think?).
  security.pam.services.su.allowNullPassword = true;
  security.pam.services.sudo.allowNullPassword = true;
  # This is skips `sudo`'s password auth even if you have a password,
  # it may be useful to get out of a tricky situation with authentication management later...
  security.sudo.wheelNeedsPassword = false;

  # This is just good practice since we want to control everything from this config.
  users.mutableUsers = false;
  # This prevents any mishaps with SSH server exposure since the empty password is _definitely_ vulnerable. Use an SSH key!
  services.openssh.settings.PasswordAuthentication = false;
}
```

If any more applications fail to accept an empty password, check things in `/etc/pam.d/` for what services exist, do some `strace` sleuthing to figure out what service the application is trying to use, and add it alongside `polkit-1`, `su`, and `sudo`.

Is setting `allowNullPassword = true` fine for the entire `polkit-1` service? Other login screens constrain it to their scope (https://github.com/NixOS/nixpkgs/pull/321944), but GDM just delegates it I think.

It seems like @trofi was the one who last investigated the linked PAM/empty-password issue. I don't want to bother you with something old, but if you have any insights as to if this is the right approach and might be a good patch, or if I'm doing something super wrong, I'd be incredibly grateful!

As-is, this appears to work for me and prevents the issue of GNOME Keychain not unlocking after autologin when my desktop's password was just `password`.
