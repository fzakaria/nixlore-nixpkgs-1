From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.guix: wrong paths in environment if XDG_CONFIG_HOME unset
Date: Thu, 15 Aug 2024 07:30:24 +0000
Message-ID: <334798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334798
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I don't have `XDG_CONFIG_HOME` in `environment.sessionVariables`, I cannot use the paths from module in env vars. For example my GUIX_LOCPATH ends up
```
❯ printenv GUIX_LOCPATH
/guix/current/lib/locale:/home/ruther/.guix-home/profile/lib/locale:/home/ruther/.guix-profile/lib/locale
```
The same goes for PATH, though there I am not really sure what tries to put the guix stuff into it. I cannot find it in the module and it doesn't seem like I would have anything else related to guix that would do this for now.

### Steps To Reproduce
Remove XDG_CONFIG_HOME from environment.sessionVariables, enable guix service, and observe this behavior in another TTY.

### Expected behavior
Instead of relying on this variable, there should be a default of `$HOME/.config`. I've noticed the module correctly does this for activation, but for the environment.sessionVariables that are set through pam, this is not done.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334798
