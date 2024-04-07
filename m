From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: NixOS options for pam_umask
Date: Sun, 07 Apr 2024 03:33:18 +0000
Message-ID: <302262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302262
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no module options to configure [pam_umask](https://linux.die.net/man/8/pam_umask).

I think the interface should be to have `security.pam.services.<name>.umask` as an attribute set of the options provided by `pam_umask`.

For example,
```nix
security.pam.services.sshd.umask = {
  umask = "0022";
  debug = true;
};
```
Would produce the following line in `/etc/pam.d/sshd`,
```
session optional pam_umask.so umask=0022 debug
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302262
