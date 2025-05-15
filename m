From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 3.3.2 -> 3.4.0
Date: Thu, 15 May 2025 20:24:40 +0000
Message-ID: <407265.c2884972199@nixpkgs.nixlore.dev>
In-Reply-To: <407265@nixpkgs.nixlore.dev>
References: <407265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407265#issuecomment-2884972199
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
______________________________ test_valid_chroots ______________________________

pmb_args = None, mock_devices_find_path = None

    def test_valid_chroots(pmb_args, mock_devices_find_path):
        """Test that Chroot objects work as expected"""
    
        work = get_context().config.work
    
        chroot = Chroot.native()
        assert chroot.type == ChrootType.NATIVE
        assert chroot.name == ""
        assert chroot.arch in Arch.supported()
        assert not chroot.exists()  # Shouldn't be created
        assert chroot.path == work / "chroot_native"
        assert str(chroot) == "native"
    
        chroot = Chroot.buildroot(Arch.aarch64)
>       assert chroot.type == ChrootType.BUILDROOT
E       AssertionError: assert <ChrootType.NATIVE: 'native'> == <ChrootType.BUILDROOT: 'buildroot'>
E        +  where <ChrootType.NATIVE: 'native'> = <pmb.core.chroot.Chroot object at 0xfffff6299c70>.type
E        +  and   <ChrootType.BUILDROOT: 'buildroot'> = ChrootType.BUILDROOT

test/core/test_chroot.py:25: AssertionError
---------------------------- Captured stdout setup -----------------------------
CONFIG: /build/source/.pytest_tmp/pmbootstrap2/pmbootstrap_v3.cfg
mock_set_context(<pmb.core.context.Context object at 0xfffff74cd4c0>)
WORK: /build/source/.pytest_tmp/pmbootstrap2/work
=========================== short test summary info ============================
FAILED test/core/test_chroot.py::test_valid_chroots - AssertionError: assert <ChrootType.NATIVE: 'native'> == <ChrootType.BUILDRO...
======= 1 failed, 30 passed, 1 skipped, 2 deselected, 1 xfailed in 0.40s =======
```
