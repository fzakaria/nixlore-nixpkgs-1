From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.16 -> 1.9.16p2
Date: Sat, 30 Nov 2024 21:24:47 +0000
Message-ID: <355672.c2509390171@nixpkgs.nixlore.dev>
In-Reply-To: <355672@nixpkgs.nixlore.dev>
References: <355672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355672#issuecomment-2509390171
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pmbootstrap` failed to build because of one test:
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
E        +  where <ChrootType.NATIVE: 'native'> = <pmb.core.chroot.Chroot object at 0x7fffec9ba150>.type
E        +  and   <ChrootType.BUILDROOT: 'buildroot'> = ChrootType.BUILDROOT

pmb/core/test_chroot.py:22: AssertionError
---------------------------- Captured stdout setup -----------------------------
CONFIG: /build/source/.pytest_tmp/pmbootstrap2/pmbootstrap_v3.cfg
mock_set_context(<pmb.core.context.Context object at 0x7fffe7e74f20>)
WORK: /build/source/.pytest_tmp/pmbootstrap2/work
=========================== short test summary info ============================
FAILED pmb/core/test_chroot.py::test_valid_chroots - AssertionError: assert <ChrootType.NATIVE: 'native'> == <ChrootType.BUILDRO...
============ 1 failed, 16 passed, 1 deselected, 1 xfailed in 14.91s ============
```
It does build correctly alone though.
