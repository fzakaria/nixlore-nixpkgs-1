From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_15.virtualbox
Date: Fri, 30 May 2025 02:19:57 +0000
Message-ID: <412144.c2921051838@nixpkgs.nixlore.dev>
In-Reply-To: <412144@nixpkgs.nixlore.dev>
References: <412144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412144#issuecomment-2921051838
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my investigation, this is most likely being caused by the removal of the following lines from `lib/modules/6.14.8/source/scripts/Makefile.lib` in the kbuild build system.

```make
# Backward compatibility
asflags-y  += $(EXTRA_AFLAGS)
ccflags-y  += $(EXTRA_CFLAGS)
cppflags-y += $(EXTRA_CPPFLAGS)
ldflags-y  += $(EXTRA_LDFLAGS)
```

Therefore, this is most likely a VirtualBox problem, as they are relying on `EXTRA_CFLAGS` to define include directories.
