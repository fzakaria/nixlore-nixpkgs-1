From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Mon, 07 Apr 2025 15:18:13 +0000
Message-ID: <375376.c2783701102@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2783701102
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my servers also seemed to have hit that issue. Relevant snippet from the journal:

```
Apr 07 05:24:17 s3 systemd[1]: Reexecution requested from client PID 112891 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Apr 07 05:24:17 s3 systemd[1]: Reexecuting.
Apr 07 05:24:17 s3 systemd[1]: systemd 256.10 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIB>
Apr 07 05:24:17 s3 systemd[1]: Detected virtualization vmware.
Apr 07 05:24:17 s3 systemd[1]: Detected architecture x86-64.
Apr 07 05:24:18 s3 systemd[1]: bpf-restrict-fs: LSM BPF program attached
Apr 07 05:25:48 s3 systemd[1]: Failed to fork off sandboxing environment for executing generators: Protocol error
Apr 07 05:25:48 s3 systemd[1]: Freezing execution.
```

The server also has an NFS mount (though not through a Wireguard tunnel), supporting your idea that it's somehow related to NFS.

Some speculation without further debugging: Could it be that the problem happens when the NFS server is not reachable while systemd is restarting? In my case, that probably happens because I'm updating all servers at the same time. In your case, possibly because switch-to-configuration is stopping Wireguard before restarting systemd?

Edit: Reading a bit of code, it looks like the "Protocol error" is coming directly from the `clone` system call. The error message is here:

https://github.com/systemd/systemd/blob/a94520dc78c34b5b5f86c2b13f6930d749503e3c/src/core/manager.c#L4076-L4083

And `safe_fork` calls `clone`:

https://github.com/systemd/systemd/blob/a94520dc78c34b5b5f86c2b13f6930d749503e3c/src/basic/process-util.c#L1625-L1634

It's not obvious why `clone` would return EPROTO, though.
