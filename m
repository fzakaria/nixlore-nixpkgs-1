From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix UI language selection in virtualbox
Date: Tue, 26 Nov 2024 20:26:50 +0000
Message-ID: <358400.c2501851998@nixpkgs.nixlore.dev>
In-Reply-To: <358400@nixpkgs.nixlore.dev>
References: <358400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358400#issuecomment-2501851998
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off, thank you for your feedback @Yarny0 !

> However, this breaks the `nixosTests.virtualbox.net-hostonlyif` vm test: It fails after 30 minutes with:
> 
> ```
> command `su - alice -c 'for i in $(seq 1000); do if ipaddr="$(VBoxManage guestproperty get test1 /VirtualBox/GuestInfo/Net/1/V4/IP | sed -n -e '"'"'s/^Value: //p'"'"')" && [ -n "$ipaddr" ]; then echo "$ipaddr"; exit 0; fi; sleep 1; done; echo '"'"'Could not get IPv4 address for test1!'"'"' >&2; exit 1'` failed (exit code 1)
> ```
> 
> From investiagting further, it seems it spends most of its time in `wait_for_vm_boot_test{1,2}`, but I failed to find out why this happens. I suspect VirtualBox now responds to one of the `VBoxManaged` calls with localized output which isn't recognized by the test script anymore.

Just to cover all bases: Does this test pass without the cherry-picked commit?

~~If you're correct and it is because of the localization, this would mean that the test would need to be adjusted.~~
(tested manually on existing VM and it is not localized)

If it expects files at a certain location, either the files need to be distributed more fine-grained (not seeing forward to that) or the test needs to be changed accordingly.
