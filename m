From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Sun, 04 Jan 2026 22:25:19 +0000
Message-ID: <346922.c3708481588@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3708481588
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If both changes (pam_umask module + your proposed list here) are merged at once, then I think these "breaking changes" don't come up at all.

The first case happens when someone has enabled `pam_umask` by adding the PAM rule themselves. This configuration would work for them (because they want `077`), but step (3) would break it for them. While it's true the user would be doing something off the beaten path with PAM by adding their own `pam_umask` rule, they are still not expecting the `security.loginDefs` defaults to change on them in a way that breaks their system.

The second case happens when someone has manually configured `UMASK` expecting it to apply to both file creation and home directory creation. Step (2) effectively reverts their change for home directory creation.

In both cases, I think these are breaking changes that we should warn about.

> Do you think it's feasible to bundle them together? I'm happy to update my current PR.

No, I think we should keep them split:

* First, we can add the `umask` rule as your PR currently does it. This is a truly backward-compatible change, so we can also backport it to 25.11 for users who want to enable it manually.
* Second, we can make the changes from steps 2, 3, and 4 above in a single PR. Since this is a breaking change for a small number of users, we should make a breaking changes announcement for it and not backport the change.
