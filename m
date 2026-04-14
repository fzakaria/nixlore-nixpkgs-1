From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: replace 'text' with structured PAM rules
Date: Tue, 14 Apr 2026 20:58:43 +0000
Message-ID: <420889.r4109182320@nixpkgs.nixlore.dev>
In-Reply-To: <420889@nixpkgs.nixlore.dev>
References: <420889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420889#pullrequestreview-4109182320
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After my code-only review last time, I rebuilt all 3 desktop/laptop and 6 server machines that include gdm, fprintd, and vsftpd at least. Once with nixos-unstable and once with this branch rebased on it and diffed all of /etc/pam.d.

All changes were
* whitespace
* using absolute store paths for pam modules.
* autorder comments.

Except for gdm-fingerprint where the file is now absent if fprintd is disabled, which makes sense. from the diff (`gdm-fingerprint` vs `gdm-fingerprint.text` in the `mkIf`).

Also ran the following pam-related vm-tests for good measure: 
```
nom-build --keep-going \
     -A nixosTests.pam-file-contents \
     -A nixosTests.pam-lastlog \
     -A nixosTests.pam-oath-login \
     -A nixosTests.pam-pgsql \
     -A nixosTests.pam-u2f \
     -A nixosTests.pam-u2f-polkit \
     -A nixosTests.pam-ussh \
     -A nixosTests.pam-zfs-key \
     -A nixosTests.slurm-pam \
     -A nixosTests.ssh-agent-auth \
     -A nixosTests.google-oslogin \
     -A nixosTests.auth-mysql \
     -A nixosTests.sssd-ldap \
     -A nixosTests.sssd-legacy-config \
     -A nixosTests.kanidm \
     -A nixosTests.fscrypt \
     -A nixosTests.systemd-homed \
     -A nixosTests.openssh
```

`google-oslogin` and `pam-zfs-key` failed, but they did so on my merge base (4c1018dae018162ec878d42fec712642d214fdfa) as well. 

Looks safe, fingers crossed :crossed_fingers:

Reviewed-by: phaer <phaer@users.noreply.github.com>
