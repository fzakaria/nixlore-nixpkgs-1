From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `security/pam.nix` - Add option `extraText`
Date: Sun, 25 May 2025 19:13:20 +0000
Message-ID: <410897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410897
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/nixos/modules/security/pam.nix#L632
Currently, the `pam.nix` module only allows setting a `text` option. Setting this completely ignores all the other options you've set. In my opinion, you should also be able to simply append stuff to the bottom via a `extraText` config.

Real example:
I wanted to add a sshd login notification. For that I only need to add a single line to the `/etc/pam.d/sshd` file. I don't want to fiddle around with nixos options, having a `extraText` option here would make this very easy. (I'm using https://docs.ntfy.sh/examples/#ssh-login-alerts for those interested; EDIT: There's also `/etc/ssh/sshrc` https://stackoverflow.com/a/12788806/9878135)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410897
