From: "deepanchal" <deepanchal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Wed, 29 Jan 2025 21:21:42 +0000
Message-ID: <375376.c2622880017@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2622880017
X-GitHub-Login: deepanchal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this warning in logs from previous broken boot using `journalctl -b -1`:

```
Nov 29 21:22:43 zephyrion systemd[1]: systemd 256.7 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +Z>
Nov 29 21:22:43 zephyrion systemd[1]: Detected architecture x86-64.
Nov 29 21:22:43 zephyrion systemd[1]: /usr appears to be on its own filesystem and is not already mounted. This is not a supported setup. Some things will probably break (sometimes even silently) in mysterious ways. Consult https://systemd.io/SEPARATE_USR_IS_BROKEN for more information.
```

I found these resources to maybe resolve this issue:
- https://systemd.io/SEPARATE_USR_IS_BROKEN/
- https://github.com/nix-community/impermanence/issues/253
