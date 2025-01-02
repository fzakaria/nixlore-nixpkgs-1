From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "openjpeg: 2.5.2 -> 2.5.3"
Date: Thu, 02 Jan 2025 00:52:36 +0000
Message-ID: <370072.c2567204492@nixpkgs.nixlore.dev>
In-Reply-To: <370072@nixpkgs.nixlore.dev>
References: <370072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370072#issuecomment-2567204492
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failure was (reproduced on my machine & trofi's):
```
The following tests FAILED:
        561 - NR-ENC-X_4_2K_24_185_CBR_WB_000.tif-15-compare_dump2base (Failed)
        566 - NR-ENC-X_5_2K_24_235_CBR_STEM24_000.tif-16-compare_dump2base (Failed)
        571 - NR-ENC-X_6_2K_24_FULL_CBR_CIRCLE_000.tif-17-compare_dump2base (Failed)
        576 - NR-ENC-X_4_2K_24_185_CBR_WB_000.tif-18-compare_dump2base (Failed)
        581 - NR-ENC-X_5_2K_24_235_CBR_STEM24_000.tif-19-compare_dump2base (Failed)
        586 - NR-ENC-X_6_2K_24_FULL_CBR_CIRCLE_000.tif-20-compare_dump2base (Failed)
Errors while running CTest
```

note that we do already exclude 55 tests, in pkgs/by-name/op/openjpeg/exclude-tests:
```
Found-But-No-Test-issue1472-bigloop.j2k
Found-But-No-Test-small_world_non_consecutive_tilepart_tlm.jp2
NR-C1P0-p0_04.j2k-compare2base
NR-C1P0-p0_05.j2k-compare2base
NR-C1P0-p0_06.j2k-compare2base
NR-C1P1-p1_02.j2k-compare2base
NR-C1P1-p1_03.j2k-compare2base
NR-C1P1-p1_04.j2k-compare2base
NR-C1P1-p1_05.j2k-compare2base
NR-DEC-Bretagne1_ht_lossy.j2k-311-decode-md5
NR-DEC-CT_Phillips_JPEG2K_Decompr_Problem.j2k-13-decode-md5
NR-DEC-Marrin.jp2-18-decode-md5
NR-DEC-_00042.j2k-2-decode-md5
NR-DEC-buxI.j2k-9-decode-md5
NR-DEC-db11217111510058.jp2-306-decode-md5
NR-DEC-file409752.jp2-40-decode-md5
NR-DEC-issue134.jp2-67-decode-md5
NR-DEC-issue135.j2k-68-decode-md5
NR-DEC-issue142.j2k-66-decode-md5
NR-DEC-issue188_beach_64bitsbox.jp2-41-decode-md5
NR-DEC-issue205.jp2-253-decode-md5
NR-DEC-issue205.jp2-43-decode-md5
NR-DEC-issue206_image-000.jp2-42-decode-md5
NR-DEC-issue208.jp2-69-decode-md5
NR-DEC-issue211.jp2-70-decode-md5
NR-DEC-issue226.j2k-74-decode
NR-DEC-issue226.j2k-74-decode-md5
NR-DEC-issue228.j2k-60-decode-md5
NR-DEC-issue236-ESYCC-CDEF.jp2-254-decode-md5
NR-DEC-issue414.jp2-110-decode-md5
NR-DEC-issue559-eci-090-CIELab.jp2-255-decode-md5
NR-DEC-issue559-eci-091-CIELab.jp2-256-decode-md5
NR-DEC-kodak_2layers_lrcp.j2c-31-decode-md5
NR-DEC-kodak_2layers_lrcp.j2c-32-decode-md5
NR-DEC-p0_04.j2k-166-decode-md5
NR-DEC-p0_04.j2k-167-decode-md5
NR-DEC-p0_04.j2k-168-decode-md5
NR-DEC-p0_04.j2k-172-decode-md5
NR-DEC-p1_04.j2k-124-decode-md5
NR-DEC-p1_04.j2k-125-decode-md5
NR-DEC-p1_04.j2k-126-decode-md5
NR-DEC-p1_04.j2k-127-decode-md5
NR-DEC-p1_04.j2k-128-decode-md5
NR-DEC-p1_04.j2k-129-decode-md5
NR-DEC-p1_04.j2k-131-decode-md5
NR-DEC-p1_04.j2k-134-decode-md5
NR-DEC-p1_04.j2k-138-decode-md5
NR-DEC-p1_04.j2k-140-decode-md5
NR-DEC-tnsot_zero.jp2-307-decode-md5
NR-JP2-file2.jp2-compare2base
NR-JP2-file3.jp2-compare2base
NR-RIC-subsampling_1.jp2-compare2base
NR-RIC-subsampling_2.jp2-compare2base
NR-RIC-zoo1.jp2-compare2base
NR-RIC-zoo2.jp2-compare2base
```

may be the update works fine if we just exclude a few more tests (though excluding an ENC test would seem to be a new thing).

in any case, downgrading fixes the build on staging. i'm fine doing that until someone can invest in figuring out the new failures & what to do about them.
