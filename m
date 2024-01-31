From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Wed, 31 Jan 2024 16:20:08 +0000
Message-ID: <283777.c1919445256@nixpkgs.nixlore.dev>
In-Reply-To: <283777@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#issuecomment-1919445256
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure what to make of these test results, and also had to ``ctrl+c`` at the end because the last test hangs indefinitely.
How do these tests look CUDA-side?

Output
[Output log](https://github.com/NixOS/nixpkgs/files/14114305/tests.txt)
### command output:
```console
store/zasakp7crc07j748nvdx6cchmm1qqw5a-magma-2.7.2-test/bin🔒 via 🐍 
❯ ./run_tests.py --ngpu=2 | save ~/Downloads/tests.txt
testing_sgemm -l -NN -c                         /nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/lib/python3.11/subprocess.py:1016: RuntimeWarning: line buffering (buffering=1) isn't supported in binary mode, the default buffer size will be used
  self.stdout = io.open(c2pread, 'rb', bufsize)
  ** 161 tests failed
testing_dgemm -l -NN -c                           ** 161 tests failed
testing_cgemm -l -NN -c                           ** 161 tests failed
testing_zgemm -l -NN -c                           ** 161 tests failed
testing_sgemm -l -NC -c                           ** 161 tests failed
testing_dgemm -l -NC -c                           ** 161 tests failed
testing_cgemm -l -NC -c                           ** 161 tests failed
testing_zgemm -l -NC -c                           ** 161 tests failed
testing_sgemm -l -CN -c                           ** 161 tests failed
testing_dgemm -l -CN -c                           ** 161 tests failed
testing_cgemm -l -CN -c                           ** 161 tests failed
testing_zgemm -l -CN -c                           ** 161 tests failed
testing_sgemm -l -CC -c                           ** 161 tests failed
testing_dgemm -l -CC -c                           ** 161 tests failed
testing_cgemm -l -CC -c                           ** 161 tests failed
testing_zgemm -l -CC -c                           ** 161 tests failed
testing_sgemm -l -NT -c                           ** 161 tests failed
testing_dgemm -l -NT -c                           ** 161 tests failed
testing_cgemm -l -NT -c                           ** 161 tests failed
testing_zgemm -l -NT -c                           ** 161 tests failed
testing_sgemm -l -TN -c                           ** 161 tests failed
testing_dgemm -l -TN -c                           ** 161 tests failed
testing_cgemm -l -TN -c                           ** 161 tests failed
testing_zgemm -l -TN -c                           ** 161 tests failed
testing_sgemm -l -TT -c                           ** 161 tests failed
testing_dgemm -l -TT -c                           ** 161 tests failed
testing_cgemm -l -TT -c                           ** 161 tests failed
testing_zgemm -l -TT -c                           ** 161 tests failed

testing_sgemv -c                                  ** 131 tests failed
testing_dgemv -c                                  ** 131 tests failed
testing_cgemv -c                                  ** 131 tests failed
testing_zgemv -c                                  ** 131 tests failed
testing_sgemv -T -c                               ** 131 tests failed
testing_dgemv -T -c                               ** 131 tests failed
testing_cgemv -T -c                               ** 131 tests failed
testing_zgemv -T -c                               ** 131 tests failed
testing_sgemv -C -c                               ** 131 tests failed
testing_dgemv -C -c                               ** 131 tests failed
testing_cgemv -C -c                               ** 131 tests failed
testing_zgemv -C -c                               ** 131 tests failed

testing_ssymm -SL -L -c                           ** 131 tests failed
testing_dsymm -SL -L -c                           ** 131 tests failed
testing_chemm -SL -L -c                           ** 131 tests failed
testing_zhemm -SL -L -c                           ** 131 tests failed
testing_ssymm -SL -U -c                           ** 131 tests failed
testing_dsymm -SL -U -c                           ** 131 tests failed
testing_chemm -SL -U -c                           ** 131 tests failed
testing_zhemm -SL -U -c                           ** 131 tests failed
testing_ssymm -SR -L -c                           ** 131 tests failed
testing_dsymm -SR -L -c                           ** 131 tests failed
testing_chemm -SR -L -c                           ** 131 tests failed
testing_zhemm -SR -L -c                           ** 131 tests failed
testing_ssymm -SR -U -c                           ** 131 tests failed
testing_dsymm -SR -U -c                           ** 131 tests failed
testing_chemm -SR -U -c                           ** 131 tests failed
testing_zhemm -SR -U -c                           ** 131 tests failed

testing_ssymv -L -c                               ** 63 tests failed
testing_dsymv -L -c                               ** 63 tests failed
testing_chemv -L -c                               ** 63 tests failed
testing_zhemv -L -c                               ** 63 tests failed
testing_ssymv -U -c                               ** 63 tests failed
testing_dsymv -U -c                               ** 63 tests failed
testing_chemv -U -c                               ** 63 tests failed
testing_zhemv -U -c                               ** 63 tests failed

testing_ssyrk -L -c                               ok
testing_dsyrk -L -c                               ** 93 tests failed
testing_cherk -L -c                               ** 93 tests failed
testing_zherk -L -c                               ** 93 tests failed
testing_ssyrk -L -C -c                            ok
testing_dsyrk -L -C -c                            ** 93 tests failed
testing_cherk -L -C -c                            ** 93 tests failed
testing_zherk -L -C -c                            ** 93 tests failed
testing_ssyrk -U -c                               ok
testing_dsyrk -U -c                               ** 93 tests failed
testing_cherk -U -c                               ** 93 tests failed
testing_zherk -U -c                               ** 93 tests failed
testing_ssyrk -U -C -c                            ok
testing_dsyrk -U -C -c                            ** 93 tests failed
testing_cherk -U -C -c                            ** 93 tests failed
testing_zherk -U -C -c                            ** 93 tests failed

testing_ssyrk -L -T -c                            ok
testing_dsyrk -L -T -c                            ** 93 tests failed
testing_ssyrk -U -T -c                            ok
testing_dsyrk -U -T -c                            ** 93 tests failed

testing_ssyr2k -L -c                              ok
testing_dsyr2k -L -c                              ** 93 tests failed
testing_cher2k -L -c                              ** 93 tests failed
testing_zher2k -L -c                              ** 93 tests failed
testing_ssyr2k -L -C -c                           ok
testing_dsyr2k -L -C -c                           ** 93 tests failed
testing_cher2k -L -C -c                           ** 93 tests failed
testing_zher2k -L -C -c                           ** 93 tests failed
testing_ssyr2k -U -c                              ok
testing_dsyr2k -U -c                              ** 93 tests failed
testing_cher2k -U -c                              ** 93 tests failed
testing_zher2k -U -c                              ** 93 tests failed
testing_ssyr2k -U -C -c                           ok
testing_dsyr2k -U -C -c                           ** 93 tests failed
testing_cher2k -U -C -c                           ** 93 tests failed
testing_zher2k -U -C -c                           ** 93 tests failed

testing_ssyr2k -L -T -c                           ok
testing_dsyr2k -L -T -c                           ** 93 tests failed
testing_ssyr2k -U -T -c                           ok
testing_dsyr2k -U -T -c                           ** 93 tests failed

testing_csymv -L -c                               ** 63 tests failed
testing_zsymv -L -c                               ** 63 tests failed
testing_csymv -U -c                               ** 63 tests failed
testing_zsymv -U -c                               ** 63 tests failed

testing_strmm -SL -L -DN -c                       ** 95 tests failed
testing_dtrmm -SL -L -DN -c                       ** 97 tests failed
testing_ctrmm -SL -L -DN -c                       ** 93 tests failed
testing_ztrmm -SL -L -DN -c                       ** 97 tests failed
testing_strmm -SL -L -DU -c                       ** 95 tests failed
testing_dtrmm -SL -L -DU -c                       ** 97 tests failed
testing_ctrmm -SL -L -DU -c                       ** 93 tests failed
testing_ztrmm -SL -L -DU -c                       ** 97 tests failed
testing_strmm -SL -L -C -DN -c                    ** 95 tests failed
testing_dtrmm -SL -L -C -DN -c                    ** 97 tests failed
testing_ctrmm -SL -L -C -DN -c                    ** 93 tests failed
testing_ztrmm -SL -L -C -DN -c                    ** 97 tests failed
testing_strmm -SL -L -C -DU -c                    ** 95 tests failed
testing_dtrmm -SL -L -C -DU -c                    ** 97 tests failed
testing_ctrmm -SL -L -C -DU -c                    ** 93 tests failed
testing_ztrmm -SL -L -C -DU -c                    ** 97 tests failed
testing_strmm -SL -L -T -DN -c                    ** 95 tests failed
testing_dtrmm -SL -L -T -DN -c                    ** 97 tests failed
testing_ctrmm -SL -L -T -DN -c                    ** 93 tests failed
testing_ztrmm -SL -L -T -DN -c                    ** 97 tests failed
testing_strmm -SL -L -T -DU -c                    ** 95 tests failed
testing_dtrmm -SL -L -T -DU -c                    ** 97 tests failed
testing_ctrmm -SL -L -T -DU -c                    ** 93 tests failed
testing_ztrmm -SL -L -T -DU -c                    ** 97 tests failed
testing_strmm -SL -U -DN -c                       ** 95 tests failed
testing_dtrmm -SL -U -DN -c                       ** 97 tests failed
testing_ctrmm -SL -U -DN -c                       ** 93 tests failed
testing_ztrmm -SL -U -DN -c                       ** 97 tests failed
testing_strmm -SL -U -DU -c                       ** 95 tests failed
testing_dtrmm -SL -U -DU -c                       ** 97 tests failed
testing_ctrmm -SL -U -DU -c                       ** 93 tests failed
testing_ztrmm -SL -U -DU -c                       ** 97 tests failed
testing_strmm -SL -U -C -DN -c                    ** 95 tests failed
testing_dtrmm -SL -U -C -DN -c                    ** 97 tests failed
testing_ctrmm -SL -U -C -DN -c                    ** 93 tests failed
testing_ztrmm -SL -U -C -DN -c                    ** 97 tests failed
testing_strmm -SL -U -C -DU -c                    ** 95 tests failed
testing_dtrmm -SL -U -C -DU -c                    ** 97 tests failed
testing_ctrmm -SL -U -C -DU -c                    ** 93 tests failed
testing_ztrmm -SL -U -C -DU -c                    ** 97 tests failed
testing_strmm -SL -U -T -DN -c                    ** 95 tests failed
testing_dtrmm -SL -U -T -DN -c                    ** 97 tests failed
testing_ctrmm -SL -U -T -DN -c                    ** 93 tests failed
testing_ztrmm -SL -U -T -DN -c                    ** 97 tests failed
testing_strmm -SL -U -T -DU -c                    ** 95 tests failed
testing_dtrmm -SL -U -T -DU -c                    ** 97 tests failed
testing_ctrmm -SL -U -T -DU -c                    ** 93 tests failed
testing_ztrmm -SL -U -T -DU -c                    ** 97 tests failed
testing_strmm -SR -L -DN -c                       ** 95 tests failed
testing_dtrmm -SR -L -DN -c                       ** 97 tests failed
testing_ctrmm -SR -L -DN -c                       ** 93 tests failed
testing_ztrmm -SR -L -DN -c                       ** 97 tests failed
testing_strmm -SR -L -DU -c                       ** 95 tests failed
testing_dtrmm -SR -L -DU -c                       ** 97 tests failed
testing_ctrmm -SR -L -DU -c                       ** 93 tests failed
testing_ztrmm -SR -L -DU -c                       ** 97 tests failed
testing_strmm -SR -L -C -DN -c                    ** 95 tests failed
testing_dtrmm -SR -L -C -DN -c                    ** 97 tests failed
testing_ctrmm -SR -L -C -DN -c                    ** 94 tests failed
testing_ztrmm -SR -L -C -DN -c                    ** 97 tests failed
testing_strmm -SR -L -C -DU -c                    ** 95 tests failed
testing_dtrmm -SR -L -C -DU -c                    ** 97 tests failed
testing_ctrmm -SR -L -C -DU -c                    ** 93 tests failed
testing_ztrmm -SR -L -C -DU -c                    ** 97 tests failed
testing_strmm -SR -L -T -DN -c                    ** 95 tests failed
testing_dtrmm -SR -L -T -DN -c                    ** 97 tests failed
testing_ctrmm -SR -L -T -DN -c                    ** 93 tests failed
testing_ztrmm -SR -L -T -DN -c                    ** 97 tests failed
testing_strmm -SR -L -T -DU -c                    ** 95 tests failed
testing_dtrmm -SR -L -T -DU -c                    ** 97 tests failed
testing_ctrmm -SR -L -T -DU -c                    ** 93 tests failed
testing_ztrmm -SR -L -T -DU -c                    ** 97 tests failed
testing_strmm -SR -U -DN -c                       ** 95 tests failed
testing_dtrmm -SR -U -DN -c                       ** 97 tests failed
testing_ctrmm -SR -U -DN -c                       ** 93 tests failed
testing_ztrmm -SR -U -DN -c                       ** 97 tests failed
testing_strmm -SR -U -DU -c                       ** 95 tests failed
testing_dtrmm -SR -U -DU -c                       ** 97 tests failed
testing_ctrmm -SR -U -DU -c                       ** 93 tests failed
testing_ztrmm -SR -U -DU -c                       ** 97 tests failed
testing_strmm -SR -U -C -DN -c                    ** 95 tests failed
testing_dtrmm -SR -U -C -DN -c                    ** 97 tests failed
testing_ctrmm -SR -U -C -DN -c                    ** 93 tests failed
testing_ztrmm -SR -U -C -DN -c                    ** 97 tests failed
testing_strmm -SR -U -C -DU -c                    ** 95 tests failed
testing_dtrmm -SR -U -C -DU -c                    ** 97 tests failed
testing_ctrmm -SR -U -C -DU -c                    ** 93 tests failed
testing_ztrmm -SR -U -C -DU -c                    ** 97 tests failed
testing_strmm -SR -U -T -DN -c                    ** 95 tests failed
testing_dtrmm -SR -U -T -DN -c                    ** 97 tests failed
testing_ctrmm -SR -U -T -DN -c                    ** 93 tests failed
testing_ztrmm -SR -U -T -DN -c                    ** 97 tests failed
testing_strmm -SR -U -T -DU -c                    ** 95 tests failed
testing_dtrmm -SR -U -T -DU -c                    ** 97 tests failed
testing_ctrmm -SR -U -T -DU -c                    ** 93 tests failed
testing_ztrmm -SR -U -T -DU -c                    ** 97 tests failed

testing_strmv -L -DN -c                           ** 63 tests failed
testing_dtrmv -L -DN -c                           ** 63 tests failed
testing_ctrmv -L -DN -c                           ** 63 tests failed
testing_ztrmv -L -DN -c                           ** 63 tests failed
testing_strmv -L -DU -c                           ** 62 tests failed
testing_dtrmv -L -DU -c                           ** 62 tests failed
testing_ctrmv -L -DU -c                           ** 62 tests failed
testing_ztrmv -L -DU -c                           ** 62 tests failed
testing_strmv -L -C -DN -c                        ** 63 tests failed
testing_dtrmv -L -C -DN -c                        ** 63 tests failed
testing_ctrmv -L -C -DN -c                        ** 63 tests failed
testing_ztrmv -L -C -DN -c                        ** 63 tests failed
testing_strmv -L -C -DU -c                        ** 62 tests failed
testing_dtrmv -L -C -DU -c                        ** 62 tests failed
testing_ctrmv -L -C -DU -c                        ** 62 tests failed
testing_ztrmv -L -C -DU -c                        ** 62 tests failed
testing_strmv -L -T -DN -c                        ** 63 tests failed
testing_dtrmv -L -T -DN -c                        ** 63 tests failed
testing_ctrmv -L -T -DN -c                        ** 63 tests failed
testing_ztrmv -L -T -DN -c                        ** 63 tests failed
testing_strmv -L -T -DU -c                        ** 62 tests failed
testing_dtrmv -L -T -DU -c                        ** 62 tests failed
testing_ctrmv -L -T -DU -c                        ** 62 tests failed
testing_ztrmv -L -T -DU -c                        ** 62 tests failed
testing_strmv -U -DN -c                           ** 63 tests failed
testing_dtrmv -U -DN -c                           ** 63 tests failed
testing_ctrmv -U -DN -c                           ** 63 tests failed
testing_ztrmv -U -DN -c                           ** 63 tests failed
testing_strmv -U -DU -c                           ** 62 tests failed
testing_dtrmv -U -DU -c                           ** 62 tests failed
testing_ctrmv -U -DU -c                           ** 62 tests failed
testing_ztrmv -U -DU -c                           ** 62 tests failed
testing_strmv -U -C -DN -c                        ** 63 tests failed
testing_dtrmv -U -C -DN -c                        ** 63 tests failed
testing_ctrmv -U -C -DN -c                        ** 63 tests failed
testing_ztrmv -U -C -DN -c                        ** 63 tests failed
testing_strmv -U -C -DU -c                        ** 62 tests failed
testing_dtrmv -U -C -DU -c                        ** 62 tests failed
testing_ctrmv -U -C -DU -c                        ** 62 tests failed
testing_ztrmv -U -C -DU -c                        ** 62 tests failed
testing_strmv -U -T -DN -c                        ** 63 tests failed
testing_dtrmv -U -T -DN -c                        ** 63 tests failed
testing_ctrmv -U -T -DN -c                        ** 63 tests failed
testing_ztrmv -U -T -DN -c                        ** 63 tests failed
testing_strmv -U -T -DU -c                        ** 62 tests failed
testing_dtrmv -U -T -DU -c                        ** 62 tests failed
testing_ctrmv -U -T -DU -c                        ** 62 tests failed
testing_ztrmv -U -T -DU -c                        ** 62 tests failed

testing_strsm -SL -L -DN -c                       ** 97 tests failed
testing_dtrsm -SL -L -DN -c                       ** 97 tests failed
testing_ctrsm -SL -L -DN -c                       ** 97 tests failed
testing_ztrsm -SL -L -DN -c                       ** 97 tests failed
testing_strsm -SL -L -DU -c                       ** 97 tests failed
testing_dtrsm -SL -L -DU -c                       ** 97 tests failed
testing_ctrsm -SL -L -DU -c                       ** 97 tests failed
testing_ztrsm -SL -L -DU -c                       ** 97 tests failed
testing_strsm -SL -L -C -DN -c                    ** 97 tests failed
testing_dtrsm -SL -L -C -DN -c                    ** 97 tests failed
testing_ctrsm -SL -L -C -DN -c                    ** 97 tests failed
testing_ztrsm -SL -L -C -DN -c                    ** 97 tests failed
testing_strsm -SL -L -C -DU -c                    ** 97 tests failed
testing_dtrsm -SL -L -C -DU -c                    ** 97 tests failed
testing_ctrsm -SL -L -C -DU -c                    ** 97 tests failed
testing_ztrsm -SL -L -C -DU -c                    ** 97 tests failed
testing_strsm -SL -L -T -DN -c                    ** 97 tests failed
testing_dtrsm -SL -L -T -DN -c                    ** 97 tests failed
testing_ctrsm -SL -L -T -DN -c                    ** 97 tests failed
testing_ztrsm -SL -L -T -DN -c                    ** 97 tests failed
testing_strsm -SL -L -T -DU -c                    ** 97 tests failed
testing_dtrsm -SL -L -T -DU -c                    ** 97 tests failed
testing_ctrsm -SL -L -T -DU -c                    ** 97 tests failed
testing_ztrsm -SL -L -T -DU -c                    ** 97 tests failed
testing_strsm -SL -U -DN -c                       ** 97 tests failed
testing_dtrsm -SL -U -DN -c                       ** 97 tests failed
testing_ctrsm -SL -U -DN -c                       ** 97 tests failed
testing_ztrsm -SL -U -DN -c                       ** 97 tests failed
testing_strsm -SL -U -DU -c                       ** 97 tests failed
testing_dtrsm -SL -U -DU -c                       ** 97 tests failed
testing_ctrsm -SL -U -DU -c                       ** 97 tests failed
testing_ztrsm -SL -U -DU -c                       ** 97 tests failed
testing_strsm -SL -U -C -DN -c                    ** 97 tests failed
testing_dtrsm -SL -U -C -DN -c                    ** 97 tests failed
testing_ctrsm -SL -U -C -DN -c                    ** 97 tests failed
testing_ztrsm -SL -U -C -DN -c                    ** 97 tests failed
testing_strsm -SL -U -C -DU -c                    ** 97 tests failed
testing_dtrsm -SL -U -C -DU -c                    ** 97 tests failed
testing_ctrsm -SL -U -C -DU -c                    ** 97 tests failed
testing_ztrsm -SL -U -C -DU -c                    ** 97 tests failed
testing_strsm -SL -U -T -DN -c                    ** 97 tests failed
testing_dtrsm -SL -U -T -DN -c                    ** 97 tests failed
testing_ctrsm -SL -U -T -DN -c                    ** 97 tests failed
testing_ztrsm -SL -U -T -DN -c                    ** 97 tests failed
testing_strsm -SL -U -T -DU -c                    ** 97 tests failed
testing_dtrsm -SL -U -T -DU -c                    ** 97 tests failed
testing_ctrsm -SL -U -T -DU -c                    ** 97 tests failed
testing_ztrsm -SL -U -T -DU -c                    ** 97 tests failed
testing_strsm -SR -L -DN -c                       ** 97 tests failed
testing_dtrsm -SR -L -DN -c                       ** 97 tests failed
testing_ctrsm -SR -L -DN -c                       ** 97 tests failed
testing_ztrsm -SR -L -DN -c                       ** 97 tests failed
testing_strsm -SR -L -DU -c                       ** 97 tests failed
testing_dtrsm -SR -L -DU -c                       ** 97 tests failed
testing_ctrsm -SR -L -DU -c                       ** 97 tests failed
testing_ztrsm -SR -L -DU -c                       ** 97 tests failed
testing_strsm -SR -L -C -DN -c                    ** 97 tests failed
testing_dtrsm -SR -L -C -DN -c                    ** 97 tests failed
testing_ctrsm -SR -L -C -DN -c                    ** 97 tests failed
testing_ztrsm -SR -L -C -DN -c                    ** 97 tests failed
testing_strsm -SR -L -C -DU -c                    ** 97 tests failed
testing_dtrsm -SR -L -C -DU -c                    ** 97 tests failed
testing_ctrsm -SR -L -C -DU -c                    ** 97 tests failed
testing_ztrsm -SR -L -C -DU -c                    ** 97 tests failed
testing_strsm -SR -L -T -DN -c                    ** 97 tests failed
testing_dtrsm -SR -L -T -DN -c                    ** 97 tests failed
testing_ctrsm -SR -L -T -DN -c                    ** 97 tests failed
testing_ztrsm -SR -L -T -DN -c                    ** 97 tests failed
testing_strsm -SR -L -T -DU -c                    ** 97 tests failed
testing_dtrsm -SR -L -T -DU -c                    ** 97 tests failed
testing_ctrsm -SR -L -T -DU -c                    ** 97 tests failed
testing_ztrsm -SR -L -T -DU -c                    ** 97 tests failed
testing_strsm -SR -U -DN -c                       ** 97 tests failed
testing_dtrsm -SR -U -DN -c                       ** 97 tests failed
testing_ctrsm -SR -U -DN -c                       ** 97 tests failed
testing_ztrsm -SR -U -DN -c                       ** 97 tests failed
testing_strsm -SR -U -DU -c                       ** 97 tests failed
testing_dtrsm -SR -U -DU -c                       ** 97 tests failed
testing_ctrsm -SR -U -DU -c                       ** 97 tests failed
testing_ztrsm -SR -U -DU -c                       ** 97 tests failed
testing_strsm -SR -U -C -DN -c                    ** 97 tests failed
testing_dtrsm -SR -U -C -DN -c                    ** 97 tests failed
testing_ctrsm -SR -U -C -DN -c                    ** 97 tests failed
testing_ztrsm -SR -U -C -DN -c                    ** 97 tests failed
testing_strsm -SR -U -C -DU -c                    ** 97 tests failed
testing_dtrsm -SR -U -C -DU -c                    ** 97 tests failed
testing_ctrsm -SR -U -C -DU -c                    ** 97 tests failed
testing_ztrsm -SR -U -C -DU -c                    ** 97 tests failed
testing_strsm -SR -U -T -DN -c                    ** 97 tests failed
testing_dtrsm -SR -U -T -DN -c                    ** 97 tests failed
testing_ctrsm -SR -U -T -DN -c                    ** 97 tests failed
testing_ztrsm -SR -U -T -DN -c                    ** 97 tests failed
testing_strsm -SR -U -T -DU -c                    ** 97 tests failed
testing_dtrsm -SR -U -T -DU -c                    ** 97 tests failed
testing_ctrsm -SR -U -T -DU -c                    ** 97 tests failed
testing_ztrsm -SR -U -T -DU -c                    ** 97 tests failed
testing_strsm --ngpu 2 -SL -L -DN -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -L -DN -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -L -DN -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -L -DN -c              ** exit with signal 11
testing_strsm --ngpu 2 -SL -L -DU -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -L -DU -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -L -DU -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -L -DU -c              ** exit with signal 11
testing_strsm --ngpu 2 -SL -L -C -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -L -C -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -L -C -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -L -C -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -L -C -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -L -C -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -L -C -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -L -C -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -L -T -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -L -T -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -L -T -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -L -T -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -L -T -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -L -T -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -L -T -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -L -T -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -U -DN -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -U -DN -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -U -DN -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -U -DN -c              ** exit with signal 11
testing_strsm --ngpu 2 -SL -U -DU -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -U -DU -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -U -DU -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -U -DU -c              ** exit with signal 11
testing_strsm --ngpu 2 -SL -U -C -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -U -C -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -U -C -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -U -C -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -U -C -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -U -C -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -U -C -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -U -C -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -U -T -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -U -T -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -U -T -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -U -T -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SL -U -T -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SL -U -T -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SL -U -T -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SL -U -T -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -L -DN -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -L -DN -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -L -DN -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -L -DN -c              ** exit with signal 11
testing_strsm --ngpu 2 -SR -L -DU -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -L -DU -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -L -DU -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -L -DU -c              ** exit with signal 11
testing_strsm --ngpu 2 -SR -L -C -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -L -C -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -L -C -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -L -C -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -L -C -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -L -C -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -L -C -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -L -C -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -L -T -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -L -T -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -L -T -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -L -T -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -L -T -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -L -T -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -L -T -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -L -T -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -U -DN -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -U -DN -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -U -DN -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -U -DN -c              ** exit with signal 11
testing_strsm --ngpu 2 -SR -U -DU -c              ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -U -DU -c              ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -U -DU -c              ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -U -DU -c              ** exit with signal 11
testing_strsm --ngpu 2 -SR -U -C -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -U -C -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -U -C -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -U -C -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -U -C -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -U -C -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -U -C -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -U -C -DU -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -U -T -DN -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -U -T -DN -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -U -T -DN -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -U -T -DN -c           ** exit with signal 11
testing_strsm --ngpu 2 -SR -U -T -DU -c           ** exit with signal 11
testing_dtrsm --ngpu 2 -SR -U -T -DU -c           ** exit with signal 11
testing_ctrsm --ngpu 2 -SR -U -T -DU -c           ** exit with signal 11
testing_ztrsm --ngpu 2 -SR -U -T -DU -c           ** exit with signal 11

testing_strsv -L -DN -c                           ok
testing_dtrsv -L -DN -c                           ok
testing_ctrsv -L -DN -c                           ok
testing_ztrsv -L -DN -c                           ok
testing_strsv -L -DU -c                           ok
testing_dtrsv -L -DU -c                           ok
testing_ctrsv -L -DU -c                           ok
testing_ztrsv -L -DU -c                           ok
testing_strsv -L -C -DN -c                        ok
testing_dtrsv -L -C -DN -c                        ok
testing_ctrsv -L -C -DN -c                        ok
testing_ztrsv -L -C -DN -c                        ok
testing_strsv -L -C -DU -c                        ok
testing_dtrsv -L -C -DU -c                        ok
testing_ctrsv -L -C -DU -c                        ok
testing_ztrsv -L -C -DU -c                        ok
testing_strsv -L -T -DN -c                        ok
testing_dtrsv -L -T -DN -c                        ok
testing_ctrsv -L -T -DN -c                        ok
testing_ztrsv -L -T -DN -c                        ok
testing_strsv -L -T -DU -c                        ok
testing_dtrsv -L -T -DU -c                        ok
testing_ctrsv -L -T -DU -c                        ok
testing_ztrsv -L -T -DU -c                        ok
testing_strsv -U -DN -c                           ok
testing_dtrsv -U -DN -c                           ok
testing_ctrsv -U -DN -c                           ok
testing_ztrsv -U -DN -c                           ok
testing_strsv -U -DU -c                           ok
testing_dtrsv -U -DU -c                           ok
testing_ctrsv -U -DU -c                           ok
testing_ztrsv -U -DU -c                           ok
testing_strsv -U -C -DN -c                        ok
testing_dtrsv -U -C -DN -c                        ok
testing_ctrsv -U -C -DN -c                        ok
testing_ztrsv -U -C -DN -c                        ok
testing_strsv -U -C -DU -c                        ok
testing_dtrsv -U -C -DU -c                        ok
testing_ctrsv -U -C -DU -c                        ok
testing_ztrsv -U -C -DU -c                        ok
testing_strsv -U -T -DN -c                        ok
testing_dtrsv -U -T -DN -c                        ok
testing_ctrsv -U -T -DN -c                        ok
testing_ztrsv -U -T -DN -c                        ok
testing_strsv -U -T -DU -c                        ok
testing_dtrsv -U -T -DU -c                        ok
testing_ctrsv -U -T -DU -c                        ok
testing_ztrsv -U -T -DU -c                        ok

testing_ssymm_mgpu --ngpu 2 -L -c                 ** exit with signal 11
testing_dsymm_mgpu --ngpu 2 -L -c                 ** exit with signal 11
testing_chemm_mgpu --ngpu 2 -L -c                 ** exit with signal 11
testing_zhemm_mgpu --ngpu 2 -L -c                 ** exit with signal 11

testing_ssymv_mgpu --ngpu 2 -L -c                 ** 630 tests failed
testing_dsymv_mgpu --ngpu 2 -L -c                 ** 630 tests failed
testing_chemv_mgpu --ngpu 2 -L -c                 ** 630 tests failed
testing_zhemv_mgpu --ngpu 2 -L -c                 ** 630 tests failed
testing_ssymv_mgpu --ngpu 2 -U -c                 ** 630 tests failed
testing_dsymv_mgpu --ngpu 2 -U -c                 ** 630 tests failed
testing_chemv_mgpu --ngpu 2 -U -c                 ** 630 tests failed
testing_zhemv_mgpu --ngpu 2 -U -c                 ** 630 tests failed

testing_ssyr2k_mgpu --ngpu 2 -L -c                ** exit with signal 11
testing_dsyr2k_mgpu --ngpu 2 -L -c                ** exit with signal 11
testing_cher2k_mgpu --ngpu 2 -L -c                ** exit with signal 11
testing_zher2k_mgpu --ngpu 2 -L -c                ** exit with signal 11
testing_ssyr2k_mgpu --ngpu 2 -U -c                ** exit with signal 11
testing_dsyr2k_mgpu --ngpu 2 -U -c                ** exit with signal 11
testing_cher2k_mgpu --ngpu 2 -U -c                ** exit with signal 11
testing_zher2k_mgpu --ngpu 2 -U -c                ** exit with signal 11

testing_cblas_s -c                                ok
testing_cblas_d -c                                ok
testing_cblas_c -c                                ok
testing_cblas_z -c                                ok

testing_sgeadd --version 1 -c                     ** 131 tests failed
testing_dgeadd --version 1 -c                     ** 131 tests failed
testing_cgeadd --version 1 -c                     ** 131 tests failed
testing_zgeadd --version 1 -c                     ** 131 tests failed
testing_sgeadd --version 2 -c                     ** 131 tests failed
testing_dgeadd --version 2 -c                     ** 131 tests failed
testing_cgeadd --version 2 -c                     ** 131 tests failed
testing_zgeadd --version 2 -c                     ** 131 tests failed

testing_slacpy -c                                 ** 393 tests failed
testing_dlacpy -c                                 ** 393 tests failed
testing_clacpy -c                                 ** 393 tests failed
testing_zlacpy -c                                 ** 393 tests failed

testing_dlag2s -c                                 ** 262 tests failed
testing_zlag2c -c                                 ** 262 tests failed

testing_slange -c                                 ** 524 tests failed
testing_dlange -c                                 ** 524 tests failed
testing_clange -c                                 ** 524 tests failed
testing_zlange -c                                 ** 524 tests failed

testing_slansy -c                                 ** 378 tests failed
testing_dlansy -c                                 ** 378 tests failed
testing_clanhe -c                                 ** 378 tests failed
testing_zlanhe -c                                 ** 378 tests failed

testing_slarfg -c                                 ** 62 tests failed
testing_dlarfg -c                                 ** 62 tests failed
testing_clarfg -c                                 ** 63 tests failed
testing_zlarfg -c                                 ** 63 tests failed

testing_slascl -c                                 ** 393 tests failed
testing_dlascl -c                                 ** 393 tests failed
testing_clascl -c                                 ** 393 tests failed
testing_zlascl -c                                 ** 393 tests failed

testing_slaset -c                                 ** 1520 tests failed
testing_dlaset -c                                 ** 1520 tests failed
testing_claset -c                                 ** 1520 tests failed
testing_zlaset -c                                 ** 1520 tests failed

testing_slaset_band -c                            ** 262 tests failed
testing_dlaset_band -c                            ** 262 tests failed
testing_claset_band -c                            ** 262 tests failed
testing_zlaset_band -c                            ** 262 tests failed

testing_dlat2s -c                                 ** 252 tests failed
testing_zlat2c -c                                 ** 252 tests failed

testing_snan_inf -c                               ** 1 tests failed
testing_dnan_inf -c                               ok
testing_cnan_inf -c                               ** 1 tests failed
testing_znan_inf -c                               ok

testing_sprint -c                                 ** 1 tests failed
testing_dprint -c                                 ** 1 tests failed
testing_cprint -c                                 ** 1 tests failed
testing_zprint -c                                 ** 1 tests failed

testing_ssymmetrize -L -c                         ** 62 tests failed
testing_dsymmetrize -L -c                         ** 62 tests failed
testing_csymmetrize -L -c                         ** 62 tests failed
testing_zsymmetrize -L -c                         ** 62 tests failed
testing_ssymmetrize -U -c                         ** 62 tests failed
testing_dsymmetrize -U -c                         ** 62 tests failed
testing_csymmetrize -U -c                         ** 62 tests failed
testing_zsymmetrize -U -c                         ** 62 tests failed

testing_ssymmetrize_tiles -L -c                   ** 36 tests failed
testing_dsymmetrize_tiles -L -c                   ** 36 tests failed
testing_csymmetrize_tiles -L -c                   ** 36 tests failed
testing_zsymmetrize_tiles -L -c                   ** 36 tests failed
testing_ssymmetrize_tiles -U -c                   ** 36 tests failed
testing_dsymmetrize_tiles -U -c                   ** 36 tests failed
testing_csymmetrize_tiles -U -c                   ** 36 tests failed
testing_zsymmetrize_tiles -U -c                   ** 36 tests failed

testing_sswap -c                                  ** 61 tests failed
testing_dswap -c                                  ** 61 tests failed
testing_cswap -c                                  ** 61 tests failed
testing_zswap -c                                  ** 61 tests failed

testing_stranspose -c                             ** 62 tests failed
testing_dtranspose -c                             ** 62 tests failed
testing_ctranspose -c                             ** 124 tests failed
testing_ztranspose -c                             ** 124 tests failed

testing_strtri_diag -L -c                         ** 63 tests failed
testing_dtrtri_diag -L -c                         ** 63 tests failed
testing_ctrtri_diag -L -c                         ** 63 tests failed
testing_ztrtri_diag -L -c                         ** 63 tests failed
testing_strtri_diag -U -c                         ** 63 tests failed
testing_dtrtri_diag -U -c                         ** 63 tests failed
testing_ctrtri_diag -U -c                         ** 63 tests failed
testing_ztrtri_diag -U -c                         ** 63 tests failed

testing_constants -c                              ok

testing_operators -c                              ok

testing_parse_opts -c                             ok

testing_dsposv_gpu -L -c                          ** 63 tests failed
testing_zcposv_gpu -L -c                          ** 63 tests failed
testing_dsposv_gpu -U -c                          ** 63 tests failed
testing_zcposv_gpu -U -c                          ** 63 tests failed

testing_sposv_gpu -L -c                           ok
testing_dposv_gpu -L -c                           ** 10 tests failed
testing_cposv_gpu -L -c                           ** 3 tests failed
testing_zposv_gpu -L -c                           ** 3 tests failed
testing_sposv_gpu -U -c                           ok
testing_dposv_gpu -U -c                           ** 10 tests failed
testing_cposv_gpu -U -c                           ** 3 tests failed
testing_zposv_gpu -U -c                           ** 3 tests failed

testing_spotrf_gpu --version 1 -L -c2             ok
testing_dpotrf_gpu --version 1 -L -c2             ** 10 tests failed
testing_cpotrf_gpu --version 1 -L -c2             ** 3 tests failed
testing_zpotrf_gpu --version 1 -L -c2             ** 3 tests failed
testing_spotrf_gpu --version 1 -U -c2             ok
testing_dpotrf_gpu --version 1 -U -c2             ** 10 tests failed
testing_cpotrf_gpu --version 1 -U -c2             ** 3 tests failed
testing_zpotrf_gpu --version 1 -U -c2             ** 3 tests failed
testing_spotrf_gpu --version 2 -L -c2             ** 63 tests failed
testing_dpotrf_gpu --version 2 -L -c2             ** 63 tests failed
testing_cpotrf_gpu --version 2 -L -c2             ** 63 tests failed
testing_zpotrf_gpu --version 2 -L -c2             ** 63 tests failed
testing_spotrf_gpu --version 3 -L -c2             ok
testing_dpotrf_gpu --version 3 -L -c2             ** 10 tests failed
testing_cpotrf_gpu --version 3 -L -c2             ** 3 tests failed
testing_zpotrf_gpu --version 3 -L -c2             ** 3 tests failed
testing_spotrf_gpu --version 3 -U -c2             ok
testing_dpotrf_gpu --version 3 -U -c2             ** 10 tests failed
testing_cpotrf_gpu --version 3 -U -c2             ** 3 tests failed
testing_zpotrf_gpu --version 3 -U -c2             ** 3 tests failed
testing_spotrf_gpu --version 4 -L -c2             ** 63 tests failed
testing_dpotrf_gpu --version 4 -L -c2             ** 63 tests failed
testing_cpotrf_gpu --version 4 -L -c2             ** 63 tests failed
testing_zpotrf_gpu --version 4 -L -c2             ** 63 tests failed

testing_spotf2_gpu -L -c                          ** 84 tests failed
testing_dpotf2_gpu -L -c                          ** 84 tests failed
testing_cpotf2_gpu -L -c                          ** 84 tests failed
testing_zpotf2_gpu -L -c                          ** 84 tests failed
testing_spotf2_gpu -U -c                          ** 84 tests failed
testing_dpotf2_gpu -U -c                          ** 84 tests failed
testing_cpotf2_gpu -U -c                          ** 84 tests failed
testing_zpotf2_gpu -U -c                          ** 84 tests failed

testing_spotri_gpu -L -c                          ** 2 tests failed
testing_dpotri_gpu -L -c                          ** 24 tests failed
testing_cpotri_gpu -L -c                          ** 18 tests failed
testing_zpotri_gpu -L -c                          ** 18 tests failed
testing_spotri_gpu -U -c                          ** 2 tests failed
testing_dpotri_gpu -U -c                          ** 24 tests failed
testing_cpotri_gpu -U -c                          ** 16 tests failed
testing_zpotri_gpu -U -c                          ** 18 tests failed

testing_strtri_gpu -L -DU -c                      ok
testing_dtrtri_gpu -L -DU -c                      ** 24 tests failed
testing_ctrtri_gpu -L -DU -c                      ** 18 tests failed
testing_ztrtri_gpu -L -DU -c                      ** 18 tests failed
testing_strtri_gpu -L -DN -c                      ok
testing_dtrtri_gpu -L -DN -c                      ** 24 tests failed
testing_ctrtri_gpu -L -DN -c                      ** 18 tests failed
testing_ztrtri_gpu -L -DN -c                      ** 18 tests failed
testing_strtri_gpu -U -DU -c                      ok
testing_dtrtri_gpu -U -DU -c                      ** 24 tests failed
testing_ctrtri_gpu -U -DU -c                      ** 18 tests failed
testing_ztrtri_gpu -U -DU -c                      ** 18 tests failed
testing_strtri_gpu -U -DN -c                      ok
testing_dtrtri_gpu -U -DN -c                      ** 24 tests failed
testing_ctrtri_gpu -U -DN -c                      ** 16 tests failed
testing_ztrtri_gpu -U -DN -c                      ** 18 tests failed

testing_spotrf_mgpu --ngpu 2 -L -c                ** 18 tests failed
testing_dpotrf_mgpu --ngpu 2 -L -c                ** 24 tests failed
testing_cpotrf_mgpu --ngpu 2 -L -c                ** 18 tests failed
testing_zpotrf_mgpu --ngpu 2 -L -c                ** 18 tests failed
testing_spotrf_mgpu --ngpu 2 -U -c                ** 18 tests failed
testing_dpotrf_mgpu --ngpu 2 -U -c                ** 24 tests failed
testing_cpotrf_mgpu --ngpu 2 -U -c                ** 16 tests failed
testing_zpotrf_mgpu --ngpu 2 -U -c                ** 16 tests failed

testing_sposv -L -c                               ok
testing_dposv -L -c                               ** 10 tests failed
testing_cposv -L -c                               ** 3 tests failed
testing_zposv -L -c                               ** 3 tests failed
testing_sposv -U -c                               ok
testing_dposv -U -c                               ** 10 tests failed
testing_cposv -U -c                               ** 3 tests failed
testing_zposv -U -c                               ** 3 tests failed

testing_spotrf -L -c                              ok
testing_dpotrf -L -c                              ** 18 tests failed
testing_cpotrf -L -c                              ** 10 tests failed
testing_zpotrf -L -c                              ** 10 tests failed
testing_spotrf -U -c                              ok
testing_dpotrf -U -c                              ** 18 tests failed
testing_cpotrf -U -c                              ** 10 tests failed
testing_zpotrf -U -c                              ** 10 tests failed

testing_spotri -L -c                              ok
testing_dpotri -L -c                              ** 24 tests failed
testing_cpotri -L -c                              ** 18 tests failed
testing_zpotri -L -c                              ** 18 tests failed
testing_spotri -U -c                              ok
testing_dpotri -U -c                              ** 24 tests failed
testing_cpotri -U -c                              ** 16 tests failed
testing_zpotri -U -c                              ** 18 tests failed

testing_strtri -L -DU -c                          ok
testing_dtrtri -L -DU -c                          ** 24 tests failed
testing_ctrtri -L -DU -c                          ** 18 tests failed
testing_ztrtri -L -DU -c                          ** 18 tests failed
testing_strtri -L -DN -c                          ok
testing_dtrtri -L -DN -c                          ** 24 tests failed
testing_ctrtri -L -DN -c                          ** 18 tests failed
testing_ztrtri -L -DN -c                          ** 18 tests failed
testing_strtri -U -DU -c                          ok
testing_dtrtri -U -DU -c                          ** 24 tests failed
testing_ctrtri -U -DU -c                          ** 18 tests failed
testing_ztrtri -U -DU -c                          ** 18 tests failed
testing_strtri -U -DN -c                          ok
testing_dtrtri -U -DN -c                          ** 24 tests failed
testing_ctrtri -U -DN -c                          ** 16 tests failed
testing_ztrtri -U -DN -c                          ** 18 tests failed

testing_ssysv -L -c                               ** 18 tests failed
testing_dsysv -L -c                               ** 30 tests failed
testing_chesv -L -c                               ** 18 tests failed
testing_zhesv -L -c                               ** 18 tests failed
testing_ssysv -U -c                               ** 16 tests failed
testing_dsysv -U -c                               ** 30 tests failed
testing_chesv -U -c                               ** 17 tests failed
testing_zhesv -U -c                               ** 18 tests failed

testing_ssysv_nopiv_gpu -L -c                     ** 63 tests failed
testing_dsysv_nopiv_gpu -L -c                     ** 63 tests failed
testing_chesv_nopiv_gpu -L -c                     ** 63 tests failed
testing_zhesv_nopiv_gpu -L -c                     ** 63 tests failed
testing_ssysv_nopiv_gpu -U -c                     ** 63 tests failed
testing_dsysv_nopiv_gpu -U -c                     ** 63 tests failed
testing_chesv_nopiv_gpu -U -c                     ** 63 tests failed
testing_zhesv_nopiv_gpu -U -c                     ** 63 tests failed

testing_csysv_nopiv_gpu -L -c                     ** 63 tests failed
testing_zsysv_nopiv_gpu -L -c                     ** 63 tests failed
testing_csysv_nopiv_gpu -U -c                     ** 63 tests failed
testing_zsysv_nopiv_gpu -U -c                     ** 63 tests failed

testing_ssytrf -L --version 1 -c2               ^CTraceback (most recent call last):
  File "/nix/store/zasakp7crc07j748nvdx6cchmm1qqw5a-magma-2.7.2-test/bin/./run_tests.py", line 1762, in <module>
    (okay, fail, error, status) = run( cmd_args )
                                  ^^^^^^^^^^^^^^^
  File "/nix/store/zasakp7crc07j748nvdx6cchmm1qqw5a-magma-2.7.2-test/bin/./run_tests.py", line 1652, in run
    line = p.stdout.readline().decode()
           ^^^^^^^^^^^^^^^^^^^
KeyboardInterrupt
```
