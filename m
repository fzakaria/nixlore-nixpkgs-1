From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Mon, 28 Apr 2025 09:17:17 +0000
Message-ID: <375376.c2834564236@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2834564236
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got another „freezing execution“ today that would support the idea that an inaccessible NFS mount is the problem:

```
Apr 28 10:45:44 s3 systemd[1]: Reexecution requested from client PID 137340 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Apr 28 10:45:44 s3 systemd[1]: Reexecuting.
Apr 28 10:45:45 s3 systemd[1]: systemd 256.10 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL>
Apr 28 10:45:45 s3 systemd[1]: Detected virtualization vmware.
Apr 28 10:45:45 s3 systemd[1]: Detected architecture x86-64.
Apr 28 10:45:45 s3 systemd[1]: bpf-restrict-fs: LSM BPF program attached
Apr 28 10:45:49 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:45:55 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:00 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:05 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:21 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:31 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:41 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:47 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:46:55 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:47:06 s3 kernel: nfs: server fs not responding, timed out
Apr 28 10:47:15 s3 systemd[1]: Failed to fork off sandboxing environment for executing generators: Protocol error
Apr 28 10:47:15 s3 systemd[1]: Freezing execution.
```

The nfs module is complaining that it cannot contact the NFS server (since systemd-networkd has been stopped). Then, systemd fails to fork.
