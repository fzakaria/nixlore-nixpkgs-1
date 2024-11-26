From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix UI language selection in virtualbox
Date: Tue, 26 Nov 2024 09:04:43 +0000
Message-ID: <358400.c2500051773@nixpkgs.nixlore.dev>
In-Reply-To: <358400@nixpkgs.nixlore.dev>
References: <358400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358400#issuecomment-2500051773
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @acmelabrat, for fixing this!

Tested after cherry-picking onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/23e89b7da85c3640bbc2173fe04f4bd114342367):

- [x] `virtualboxHardened` builds
- [ ] `nixosTests.virtualbox` all build/pass
- [x] GUI is finally localized!
- [x] very simple VM starts

This is amazing!

However, this breaks the `nixosTests.virtualbox.net-hostonlyif` vm test: It fails after 30 minutes with:

```
command `su - alice -c 'for i in $(seq 1000); do if ipaddr="$(VBoxManage guestproperty get test1 /VirtualBox/GuestInfo/Net/1/V4/IP | sed -n -e '"'"'s/^Value: //p'"'"')" && [ -n "$ipaddr" ]; then echo "$ipaddr"; exit 0; fi; sleep 1; done; echo '"'"'Could not get IPv4 address for test1!'"'"' >&2; exit 1'` failed (exit code 1)
```

From investiagting further, it seems it spends most of its time in `wait_for_vm_boot_test{1,2}`, but I failed to find out why this happens.  I suspect VirtualBox now responds to one of the `VBoxManaged` calls with localized output which isn't recognized by the test script anymore.
