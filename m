From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: missing lib
Date: Tue, 17 Dec 2024 09:32:52 +0000
Message-ID: <365587.c2547936761@nixpkgs.nixlore.dev>
In-Reply-To: <365587@nixpkgs.nixlore.dev>
References: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587#issuecomment-2547936761
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

We have fix issue manually : 


1. Have create this file :

```
/etc/pam.d/vmtoolsd 
 
# Account management.
account required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so # unix (order 10900)

# Authentication management.
auth sufficient /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11600)
auth required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_deny.so # deny (order 12400)

# Password management.
password sufficient /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so # unix (order 10200)
session required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_loginuid.so # loginuid (order 10300)
session optional /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/security/pam_systemd.so # systemd (order 12000)
```

2. Copy lib `libpam.so.0` :

With symlink
`/nix/store/j8dclhkzygnwd0rsfh038jadza57x1rs-open-vm-tools-12.5.0/lib/libpam.so.0`

And now yes that work !!!

So now need to fix package.
