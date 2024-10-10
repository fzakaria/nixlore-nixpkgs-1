From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Thu, 10 Oct 2024 09:22:49 +0000
Message-ID: <327552.c2404564784@nixpkgs.nixlore.dev>
In-Reply-To: <327552@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#issuecomment-2404564784
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this message in the logs when running the nixos tests with an immutable overlay mounted on /etc. Not sure if this causes other issues at runtime. There are some messages about tmpfiles rules being ignored that might also be related.

Should we do something extra in the case of immutable /etc?
cc @nikstur 

```
vm-test-run-activation-etc-overlay-immutable> machine # [    3.252788] systemd[1]: Switching root.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.356494] systemd-journald[69]: Received SIGTERM from PID 1 (systemd).
vm-test-run-activation-etc-overlay-immutable> machine # 104[    3.432763] systemd[1]: systemd 256.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
vm-test-run-activation-etc-overlay-immutable> machine # [    3.435507] systemd[1]: Detected virtualization kvm.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.435993] systemd[1]: Detected architecture x86-64.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.436494] systemd[1]: Detected first boot.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.438539] systemd[1]: System cannot boot: Missing /etc/machine-id and /etc is mounted read-only.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.439352] systemd[1]: Booting up is supported only when:
vm-test-run-activation-etc-overlay-immutable> machine # [    3.439885] systemd[1]: 1) /etc/machine-id exists and is populated.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.440414] systemd[1]: 2) /etc/machine-id exists and is empty.
vm-test-run-activation-etc-overlay-immutable> machine # [    3.440940] systemd[1]: 3) /etc/machine-id is missing and /etc is writable.
```
