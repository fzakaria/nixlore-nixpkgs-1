From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Wed, 10 Jul 2024 05:52:12 +0000
Message-ID: <325673.c2219617804@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2219617804
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go, i ran `coredumpctl debug` with `gdb` available (just did the same as you in that comment).
Hope this helps, let me know if there is anything else i can do.

  coredump
```
[root@caretaker:~]# coredumpctl 
TIME                           PID UID GID SIG     COREFILE EXE                                                                         SIZE
Fri 2024-06-14 23:10:46 CEST 10651 991 988 SIGFPE  missing  /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3.11      -
Fri 2024-06-14 23:12:09 CEST 11855 991 988 SIGFPE  missing  /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3.11      -
Mon 2024-06-17 21:35:00 CEST  1217 991 988 SIGFPE  missing  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11      -
Mon 2024-06-17 22:29:38 CEST  5261 991 988 SIGFPE  missing  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11      -
Thu 2024-06-27 15:50:12 CEST 58230 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 143.2M
Tue 2024-07-02 21:04:25 CEST 60089 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 143.7M
Tue 2024-07-02 21:06:18 CEST  1289 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 143.7M
Tue 2024-07-02 21:07:52 CEST  1901 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 144.3M
Tue 2024-07-02 21:09:01 CEST  1997 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 143.8M
Tue 2024-07-02 21:10:07 CEST  2059 991 988 SIGSEGV present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 143.8M
Tue 2024-07-02 21:21:47 CEST  2130 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 144.5M
Tue 2024-07-09 19:19:14 CEST  1270 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 160.2M
Tue 2024-07-09 19:30:35 CEST 68405 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 156.7M
Tue 2024-07-09 19:36:29 CEST 68691 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 156.2M
Tue 2024-07-09 19:56:17 CEST 69713 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 156.7M
Tue 2024-07-09 20:01:07 CEST 69994 991 988 SIGFPE  present  /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 156.7M

[root@caretaker:~]# coredumpctl debug 68691
           PID: 68691 (pt_main_thread)
           UID: 991 (open-webui)
           GID: 988 (open-webui)
        Signal: 8 (FPE)
     Timestamp: Tue 2024-07-09 19:36:26 CEST (12h ago)
  Command Line: /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 /nix/store/wxdz5djq3p53hn1vbbfyd3afbr1dq30g-open-webui-0.3.7/bin/.open-webui-wrapped serve --host 127.0.0.1 --port 8080
    Executable: /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11
 Control Group: /system.slice/open-webui.service
          Unit: open-webui.service
         Slice: system.slice
       Boot ID: 011ed97b5519482ba46a6f75756449b8
    Machine ID: 40cfc40ed2da4d0da554be1036fc483e
      Hostname: caretaker
       Storage: /var/lib/systemd/coredump/core.pt_main_thread.991.011ed97b5519482ba46a6f75756449b8.68691.1720546586000000.zst (present)
  Size on Disk: 156.2M
       Message: Process 68691 (pt_main_thread) of user 991 dumped core.
                
                Module liblcms2.so.2 without build-id.
                Module _imagingcms.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _safetensors_rust.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libcurl-impersonate-chrome.so.4 without build-id.
                Module _wrapper.abi3.so without build-id.
                Module _regex.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libLerc.so.4 without build-id.
                Module libzstd.so.1 without build-id.
                Module libwebp.so.7 without build-id.
                Module libxcb.so.1 without build-id.
                Module libimagequant.so.0.4 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libtiff.so.6 without build-id.
                Module _imaging.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libtcmalloc_minimal.so.4 without build-id.
                Module libsentencepiece_train.so.0 without build-id.
                Module libsentencepiece.so.0 without build-id.
                Module _sentencepiece.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _pairwise_fast.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _radius_neighbors_classmode.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _vector_sentinel.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _radius_neighbors.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _argkmin_classmode.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _sorting.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _heap.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _middle_term_computer.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _cython_blas.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _datasets_pair.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _base.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _argkmin.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _dist_metrics.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _target_encoder_fast.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _csr_polynomial_expansion.cpython-311-x86_64-linux-gnu.so without build-id.
                Module sparsefuncs_fast.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _expected_mutual_info_fast.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _openmp_helpers.cpython-311-x86_64-linux-gnu.so without build-id.
                Module murmurhash.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _isfinite.cpython-311-x86_64-linux-gnu.so without build-id.
                Module unuran_wrapper.cpython-311-x86_64-linux-gnu.so without build-id.
                Module rcont.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _mvn.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _qmc_cy.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _sobol.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ansari_swilk_statistics.cpython-311-x86_64-linux-gnu.so without build-id.
                Module pypocketfft.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _uarray.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _stats_pythran.cpython-311-x86_64-linux-gnu.so without build-id.
                Module levyst.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _biasedurn.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _rgi_cython.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _rbfinterp_pythran.cpython-311-x86_64-linux-gnu.so without build-id.
                Module interpnd.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ppoly.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _bspl.cpython-311-x86_64-linux-gnu.so without build-id.
                Module dfitpack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _fitpack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module invgauss_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module skewnorm_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module nct_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module ncx2_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module ncf_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module hypergeom_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module nbinom_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module binom_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module beta_ufunc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module cython_special.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _stats.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _lsoda.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _dop.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _vode.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _quadpack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _odepack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _direct.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _pava_pybind.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _lsap.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _bglu_dense.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _interpolative.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _highs_constants.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _highs_wrapper.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _zeros.cpython-311-x86_64-linux-gnu.so without build-id.
                Module givens_elimination.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _minpack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _slsqp.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _cobyla.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _moduleTNC.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _lbfgsb.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _trlib.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _group_columns.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _minpack2.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ni_label.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _nd_image.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _rotation.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _distance_pybind.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ellip_harm_2.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _comb.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _specfun.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _cdflib.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ufuncs_cxx.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ufuncs.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _hausdorff.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _distance_wrap.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _voronoi.cpython-311-x86_64-linux-gnu.so without build-id.
                Module messagestream.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _qhull.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ckdtree.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _frame.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _version.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _reordering.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _matching.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _flow.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _min_spanning_tree.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _traversal.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _tools.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _shortest_path.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _zpropack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _cpropack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _dpropack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _spropack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _arpack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _superlu.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _decomp_update.cpython-311-x86_64-linux-gnu.so without build-id.
                Module cython_blas.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _matfuncs_expm.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _matfuncs_sqrtm_triu.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _decomp_lu_cython.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _solve_toeplitz.cpython-311-x86_64-linux-gnu.so without build-id.
                Module cython_lapack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _cythonized_array_utils.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _flapack.cpython-311-x86_64-linux-gnu.so without build-id.
                Module liblapack.so.3 without build-id.
                Module _fblas.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _csparsetools.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _sparsetools.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _ccallback_c.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _check_build.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libc10.so without build-id.
                Module libtorch_cpu.so without build-id.
                Module libtorch.so without build-id.
                Module libshm.so without build-id.
                Module libtorch_python.so without build-id.
                Module _C.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libtorch_global_deps.so without build-id.
                Module libopenblas.so.0 without build-id.
                Module libctranslate2.so.4 without build-id.
                Module _ext.cpython-311-x86_64-linux-gnu.so without build-id.
                Module pad.cpython-311-x86_64-linux-gnu.so without build-id.
                Module link.cpython-311-x86_64-linux-gnu.so without build-id.
                Module context.cpython-311-x86_64-linux-gnu.so without build-id.
                Module graph.cpython-311-x86_64-linux-gnu.so without build-id.
                Module filter.cpython-311-x86_64-linux-gnu.so without build-id.
                Module resampler.cpython-311-x86_64-linux-gnu.so without build-id.
                Module fifo.cpython-311-x86_64-linux-gnu.so without build-id.
                Module stream.cpython-311-x86_64-linux-gnu.so without build-id.
                Module plane.cpython-311-x86_64-linux-gnu.so without build-id.
                Module layout.cpython-311-x86_64-linux-gnu.so without build-id.
                Module stream.cpython-311-x86_64-linux-gnu.so without build-id.
                Module plane.cpython-311-x86_64-linux-gnu.so without build-id.
                Module plane.cpython-311-x86_64-linux-gnu.so without build-id.
                Module reformatter.cpython-311-x86_64-linux-gnu.so without build-id.
                Module format.cpython-311-x86_64-linux-gnu.so without build-id.
                Module output.cpython-311-x86_64-linux-gnu.so without build-id.
                Module input.cpython-311-x86_64-linux-gnu.so without build-id.
                Module motionvectors.cpython-311-x86_64-linux-gnu.so without build-id.
                Module stream.cpython-311-x86_64-linux-gnu.so without build-id.
                Module format.cpython-311-x86_64-linux-gnu.so without build-id.
                Module streams.cpython-311-x86_64-linux-gnu.so without build-id.
                Module sidedata.cpython-311-x86_64-linux-gnu.so without build-id.
                Module dictionary.cpython-311-x86_64-linux-gnu.so without build-id.
                Module packet.cpython-311-x86_64-linux-gnu.so without build-id.
                Module pyio.cpython-311-x86_64-linux-gnu.so without build-id.
                Module core.cpython-311-x86_64-linux-gnu.so without build-id.
                Module context.cpython-311-x86_64-linux-gnu.so without build-id.
                Module frame.cpython-311-x86_64-linux-gnu.so without build-id.
                Module error.cpython-311-x86_64-linux-gnu.so without build-id.
                Module utils.cpython-311-x86_64-linux-gnu.so without build-id.
                Module enum.cpython-311-x86_64-linux-gnu.so without build-id.
                Module option.cpython-311-x86_64-linux-gnu.so without build-id.
                Module descriptor.cpython-311-x86_64-linux-gnu.so without build-id.
                Module format.cpython-311-x86_64-linux-gnu.so without build-id.
                Module codec.cpython-311-x86_64-linux-gnu.so without build-id.
                Module bytesource.cpython-311-x86_64-linux-gnu.so without build-id.
                Module buffer.cpython-311-x86_64-linux-gnu.so without build-id.
                Module frame.cpython-311-x86_64-linux-gnu.so without build-id.
                Module frame.cpython-311-x86_64-linux-gnu.so without build-id.
                Module logging.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libatomic.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libv4lconvert.so.0 without build-id.
                Module libnuma.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libgmp.so.10 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libnettle.so.8 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libsoxr.so.0 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libzimg.so.2 without build-id.
                Module libass.so.9 without build-id.
                Module libpostproc.so.56 without build-id.
                Module libva-drm.so.2 without build-id.
                Module libv4l2.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libdrm.so.2 without build-id.
                Module libva.so.2 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.199 without build-id.
                Module libx264.so.164 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libtheoradec.so.1 without build-id.
                Module libtheoraenc.so.1 without build-id.
                Module libSvtAv1Enc.so.2 without build-id.
                Module libspeex.so.1 without build-id.
                Module libopus.so.0 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libvpx.so.9 without build-id.
                Module libssh.so.4 without build-id.
                Module libsrt.so.1.5 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libswresample.so.4 without build-id.
                Module libswscale.so.6 without build-id.
                Module libavfilter.so.8 without build-id.
                Module libavutil.so.57 without build-id.
                Module libavdevice.so.59 without build-id.
                Module libavcodec.so.59 without build-id.
                Module libavformat.so.59 without build-id.
                Module _core.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libcrypt.so.2 without build-id.
                Module hnswlib.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libabsl_log_severity.so.2401.0.0 without build-id.
                Module libabsl_raw_logging_internal.so.2401.0.0 without build-id.
                Module libabsl_throw_delegate.so.2401.0.0 without build-id.
                Module libabsl_spinlock_wait.so.2401.0.0 without build-id.
                Module libabsl_base.so.2401.0.0 without build-id.
                Module libabsl_string_view.so.2401.0.0 without build-id.
                Module libabsl_strings_internal.so.2401.0.0 without build-id.
                Module libabsl_int128.so.2401.0.0 without build-id.
                Module libabsl_strings.so.2401.0.0 without build-id.
                Module libabsl_str_format_internal.so.2401.0.0 without build-id.
                Module libabsl_bad_variant_access.so.2401.0.0 without build-id.
                Module libabsl_demangle_internal.so.2401.0.0 without build-id.
                Module libabsl_malloc_internal.so.2401.0.0 without build-id.
                Module libabsl_debugging_internal.so.2401.0.0 without build-id.
                Module libabsl_symbolize.so.2401.0.0 without build-id.
                Module libabsl_strerror.so.2401.0.0 without build-id.
                Module libabsl_stacktrace.so.2401.0.0 without build-id.
                Module libabsl_bad_optional_access.so.2401.0.0 without build-id.
                Module libabsl_crc_cpu_detect.so.2401.0.0 without build-id.
                Module libabsl_crc_internal.so.2401.0.0 without build-id.
                Module libabsl_crc32c.so.2401.0.0 without build-id.
                Module libabsl_crc_cord_state.so.2401.0.0 without build-id.
                Module libabsl_time_zone.so.2401.0.0 without build-id.
                Module libabsl_civil_time.so.2401.0.0 without build-id.
                Module libabsl_time.so.2401.0.0 without build-id.
                Module libabsl_kernel_timeout_internal.so.2401.0.0 without build-id.
                Module libabsl_graphcycles_internal.so.2401.0.0 without build-id.
                Module libabsl_synchronization.so.2401.0.0 without build-id.
                Module libabsl_cordz_handle.so.2401.0.0 without build-id.
                Module libabsl_exponential_biased.so.2401.0.0 without build-id.
                Module libabsl_cordz_functions.so.2401.0.0 without build-id.
                Module libabsl_cord_internal.so.2401.0.0 without build-id.
                Module libabsl_cordz_info.so.2401.0.0 without build-id.
                Module libabsl_cord.so.2401.0.0 without build-id.
                Module libabsl_status.so.2401.0.0 without build-id.
                Module libabsl_hashtablez_sampler.so.2401.0.0 without build-id.
                Module libabsl_low_level_hash.so.2401.0.0 without build-id.
                Module libabsl_city.so.2401.0.0 without build-id.
                Module libabsl_hash.so.2401.0.0 without build-id.
                Module libabsl_raw_hash_set.so.2401.0.0 without build-id.
                Module libabsl_log_internal_globals.so.2401.0.0 without build-id.
                Module libabsl_log_internal_fnmatch.so.2401.0.0 without build-id.
                Module libabsl_vlog_config_internal.so.2401.0.0 without build-id.
                Module libabsl_log_globals.so.2401.0.0 without build-id.
                Module libabsl_flags_commandlineflag_internal.so.2401.0.0 without build-id.
                Module libabsl_flags_commandlineflag.so.2401.0.0 without build-id.
                Module libabsl_flags_private_handle_accessor.so.2401.0.0 without build-id.
                Module libabsl_flags_program_name.so.2401.0.0 without build-id.
                Module libabsl_flags_config.so.2401.0.0 without build-id.
                Module libabsl_flags_reflection.so.2401.0.0 without build-id.
                Module libabsl_flags_marshalling.so.2401.0.0 without build-id.
                Module libabsl_flags_internal.so.2401.0.0 without build-id.
                Module libabsl_log_entry.so.2401.0.0 without build-id.
                Module libabsl_log_sink.so.2401.0.0 without build-id.
                Module libabsl_log_internal_log_sink_set.so.2401.0.0 without build-id.
                Module libabsl_log_internal_proto.so.2401.0.0 without build-id.
                Module libabsl_log_internal_format.so.2401.0.0 without build-id.
                Module libabsl_examine_stack.so.2401.0.0 without build-id.
                Module libabsl_log_internal_nullguard.so.2401.0.0 without build-id.
                Module libabsl_log_internal_message.so.2401.0.0 without build-id.
                Module libabsl_log_internal_conditions.so.2401.0.0 without build-id.
                Module libabsl_leak_check.so.2401.0.0 without build-id.
                Module libabsl_log_internal_check_op.so.2401.0.0 without build-id.
                Module libabsl_statusor.so.2401.0.0 without build-id.
                Module libabsl_log_initialize.so.2401.0.0 without build-id.
                Module libabsl_die_if_null.so.2401.0.0 without build-id.
                Module libprotobuf.so.25.3.0 without build-id.
                Module _message.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _api_implementation.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libcares.so.2 without build-id.
                Module cygrpc.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _psutil_posix.abi3.so without build-id.
                Module _psutil_linux.abi3.so without build-id.
                Module _wrappers.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libyaml-0.so.2 without build-id.
                Module _yaml.cpython-311-x86_64-linux-gnu.so without build-id.
                Module tokenizers.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libprotobuf-lite.so.32 without build-id.
                Module onnxruntime_pybind11_state.so without build-id.
                Module _generator.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _sfc64.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _pcg64.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _philox.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _mt19937.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _bounded_integers.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _common.cpython-311-x86_64-linux-gnu.so without build-id.
                Module bit_generator.cpython-311-x86_64-linux-gnu.so without build-id.
                Module mtrand.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _pocketfft_internal.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _umath_linalg.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _multiarray_tests.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libgomp.so.1 without build-id.
                Module libgfortran.so.5 without build-id.
                Module libblas.so.3 without build-id.
                Module _multiarray_umath.cpython-311-x86_64-linux-gnu.so without build-id.
                Module __init__.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _sqlite_ext.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module _psycopg.cpython-311-x86_64-linux-gnu.so without build-id.
                Module orjson.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libmpdec.so.4 without build-id.
                Module _pydantic_core.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _frozenlist.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _cares.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _websocket.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libllhttp.so.9.2 without build-id.
                Module _http_parser.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _http_writer.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _helpers.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _quoting_c.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _multidict.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libexpat.so.1 without build-id.
                Module _elementpath.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libxml2.so.2 without build-id.
                Module libexslt.so.0 without build-id.
                Module libxslt.so.1 without build-id.
                Module etree.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module _brotlicffi.abi3.so without build-id.
                Module _bcrypt.cpython-311-x86_64-linux-gnu.so without build-id.
                Module libffi.so.8 without build-id.
                Module _cffi_backend.cpython-311-x86_64-linux-gnu.so without build-id.
                Module _rust.cpython-311-x86_64-linux-gnu.so without build-id.
                Module liblzma.so.5 without build-id.
                Module libbz2.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Stack trace of thread 68735:
                #0  0x00007f6ac2ff60b4 gemm_driver.isra.0 (libopenblas.so.0 + 0x2060b4)
                #1  0x00007f6ac2ff6513 sgemm_thread_tn (libopenblas.so.0 + 0x206513)
                #2  0x00007f6ac2f111d5 sgemm_ (libopenblas.so.0 + 0x1211d5)
                #3  0x00007f6a770ae5b9 _ZN2at6native7cpublas4gemmENS0_13TransposeTypeES2_lllfPKflS4_lfPfl (libtorch_cpu.so + 0x18ae5b9)
                #4  0x00007f6a771e976b _ZN2at6nativeL15addmm_impl_cpu_ERNS_6TensorERKS1_S1_S1_RKN3c106ScalarES8_ (libtorch_cpu.so + 0x19e976b)
                #5  0x00007f6a771ea03a _ZN2at6native24structured_addmm_out_cpu4implERKNS_6TensorES4_S4_RKN3c106ScalarES8_S4_ (libtorch_cpu.so + 0x19ea03a)
                #6  0x00007f6a7810be3c _ZN2at12_GLOBAL__N_117wrapper_CPU_addmmERKNS_6TensorES3_S3_RKN3c106ScalarES7_ (libtorch_cpu.so + 0x290be3c)
                #7  0x00007f6a7810bec0 _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFN2at6TensorERKS6_S8_S8_RKNS_6ScalarESB_EXadL_ZNS5_12_GLOBAL__N_117wrapper_CPU_addmmES8_S8_S8_SB_SB_EEEES6_NS_4guts8typelist8typelistIJS8_S8_S8_SB_SB_EEEEESC_E4callEPNS_14OperatorKernelENS_14DispatchKeySetES8_S8_S8_SB_SB_ (libtorch_cpu.so + 0x290bec0)
                #8  0x00007f6a77980da7 _ZN2at4_ops5addmm10redispatchEN3c1014DispatchKeySetERKNS_6TensorES6_S6_RKNS2_6ScalarES9_ (libtorch_cpu.so + 0x2180da7)
                #9  0x00007f6a79aa0ed9 _ZN5torch8autograd12VariableType12_GLOBAL__N_15addmmEN3c1014DispatchKeySetERKN2at6TensorES8_S8_RKNS3_6ScalarESB_ (libtorch_cpu.so + 0x42a0ed9)
                #10 0x00007f6a79aa18c2 _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFN2at6TensorENS_14DispatchKeySetERKS6_S9_S9_RKNS_6ScalarESC_EXadL_ZN5torch8autograd12VariableType12_GLOBAL__N_15addmmES7_S9_S9_S9_SC_SC_EEEES6_NS_4guts8typelist8typelistIJS7_S9_S9_S9_SC_SC_EEEEESD_E4callEPNS_14OperatorKernelES7_S9_S9_S9_SC_SC_ (libtorch_cpu.so + 0x42a18c2)
                #11 0x00007f6a779f7d01 _ZN2at4_ops5addmm4callERKNS_6TensorES4_S4_RKN3c106ScalarES8_ (libtorch_cpu.so + 0x21f7d01)
                #12 0x00007f6a771cedcc _ZN2at6nativeL18_flatten_nd_linearERKNS_6TensorES3_S3_ (libtorch_cpu.so + 0x19cedcc)
                #13 0x00007f6a771cfdf3 _ZN2at6native6linearERKNS_6TensorES3_RKSt8optionalIS1_E (libtorch_cpu.so + 0x19cfdf3)
                #14 0x00007f6a7841ebc6 _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFN2at6TensorERKS6_S8_RKSt8optionalIS6_EEXadL_ZNS5_12_GLOBAL__N_112_GLOBAL__N_141wrapper_CompositeImplicitAutograd__linearES8_S8_SC_EEEES6_NS_4guts8typelist8typelistIJS8_S8_SC_EEEEESD_E4callEPNS_14OperatorKernelENS_14DispatchKeySetES8_S8_SC_ (libtorch_cpu.so + 0x2c1ebc6)
                #15 0x00007f6a779e0084 _ZN2at4_ops6linear4callERKNS_6TensorES4_RKSt8optionalIS2_E (libtorch_cpu.so + 0x21e0084)
                #16 0x00007f6a822562b2 _ZN5torch8autogradL18THPVariable_linearEP7_objectS2_S2_ (libtorch_python.so + 0x6562b2)
                #17 0x00007f6b1a24a839 cfunction_call (libpython3.11.so.1.0 + 0x24a839)
                #18 0x00007f6b1a20160d _PyObject_MakeTpCall (libpython3.11.so.1.0 + 0x20160d)
                #19 0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #20 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #21 0x00007f6b1a24eaf3 method_vectorcall (libpython3.11.so.1.0 + 0x24eaf3)
                #22 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #23 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #24 0x00007f6b1a24eaf3 method_vectorcall (libpython3.11.so.1.0 + 0x24eaf3)
                #25 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #26 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #27 0x00007f6b1a24abc6 _PyObject_FastCallDictTstate (libpython3.11.so.1.0 + 0x24abc6)
                #28 0x00007f6b1a24b287 slot_tp_call (libpython3.11.so.1.0 + 0x24b287)
                #29 0x00007f6b1a20160d _PyObject_MakeTpCall (libpython3.11.so.1.0 + 0x20160d)
                #30 0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #31 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #32 0x00007f6b1a24eaf3 method_vectorcall (libpython3.11.so.1.0 + 0x24eaf3)
                #33 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #34 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #35 0x00007f6b1a24eaf3 method_vectorcall (libpython3.11.so.1.0 + 0x24eaf3)
                #36 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #37 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #38 0x00007f6b1a24abc6 _PyObject_FastCallDictTstate (libpython3.11.so.1.0 + 0x24abc6)
                #39 0x00007f6b1a24b300 slot_tp_call (libpython3.11.so.1.0 + 0x24b300)
                #40 0x00007f6b1a20160d _PyObject_MakeTpCall (libpython3.11.so.1.0 + 0x20160d)
                #41 0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #42 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #43 0x00007f6b1a24eb98 method_vectorcall (libpython3.11.so.1.0 + 0x24eb98)
                #44 0x00007f6b1a2341d8 _PyVectorcall_Call (libpython3.11.so.1.0 + 0x2341d8)
                #45 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #46 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #47 0x00007f6b1a24eb98 method_vectorcall (libpython3.11.so.1.0 + 0x24eb98)
                #48 0x00007f6b1a2341d8 _PyVectorcall_Call (libpython3.11.so.1.0 + 0x2341d8)
                #49 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #50 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #51 0x00007f6b1a24ac75 _PyObject_FastCallDictTstate (libpython3.11.so.1.0 + 0x24ac75)
                #52 0x00007f6b1a24b287 slot_tp_call (libpython3.11.so.1.0 + 0x24b287)
                #53 0x00007f6b1a20160d _PyObject_MakeTpCall (libpython3.11.so.1.0 + 0x20160d)
                #54 0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #55 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #56 0x00007f6b1a24eaf3 method_vectorcall (libpython3.11.so.1.0 + 0x24eaf3)
                #57 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #58 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #59 0x00007f6b1a24eaf3 method_vectorcall (libpython3.11.so.1.0 + 0x24eaf3)
                #60 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #61 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #62 0x00007f6b1a24abc6 _PyObject_FastCallDictTstate (libpython3.11.so.1.0 + 0x24abc6)
                #63 0x00007f6b1a24b300 slot_tp_call (libpython3.11.so.1.0 + 0x24b300)
                
                Stack trace of thread 68694:
                #0  0x00007f6b19db9c5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f6b19dc4256 __new_sem_wait_slow64 (libc.so.6 + 0x95256)
                #2  0x00007f6b1a13052d PyThread_acquire_lock_timed (libpython3.11.so.1.0 + 0x13052d)
                #3  0x00007f6b1a36e3a9 acquire_timed (libpython3.11.so.1.0 + 0x36e3a9)
                #4  0x00007f6b1a36e8bd lock_PyThread_acquire_lock (libpython3.11.so.1.0 + 0x36e8bd)
                #5  0x00007f6b1a240ecd method_vectorcall_VARARGS_KEYWORDS (libpython3.11.so.1.0 + 0x240ecd)
                #6  0x00007f6b1a25adf3 PyObject_Vectorcall (libpython3.11.so.1.0 + 0x25adf3)
                #7  0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #8  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #9  0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #10 0x00007f6b1a24a003 thread_run (libpython3.11.so.1.0 + 0x24a003)
                #11 0x00007f6b1a10e582 pythread_wrapper (libpython3.11.so.1.0 + 0x10e582)
                #12 0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #13 0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68691:
                #0  0x00007f6b19e39206 epoll_wait (libc.so.6 + 0x10a206)
                #1  0x00007f6b192bd6ea select_epoll_poll (select.cpython-311-x86_64-linux-gnu.so + 0x36ea)
                #2  0x00007f6b1a0fb30c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfb30c)
                #3  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #4  0x00007f6b1a2341d8 _PyVectorcall_Call (libpython3.11.so.1.0 + 0x2341d8)
                #5  0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #6  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #7  0x00007f6b1a2341d8 _PyVectorcall_Call (libpython3.11.so.1.0 + 0x2341d8)
                #8  0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #9  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #10 0x00007f6b1a24eb98 method_vectorcall (libpython3.11.so.1.0 + 0x24eb98)
                #11 0x00007f6b1a2341d8 _PyVectorcall_Call (libpython3.11.so.1.0 + 0x2341d8)
                #12 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #13 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #14 0x00007f6b1a2341d8 _PyVectorcall_Call (libpython3.11.so.1.0 + 0x2341d8)
                #15 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #16 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #17 0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #18 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #19 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #20 0x00007f6b1a24abc6 _PyObject_FastCallDictTstate (libpython3.11.so.1.0 + 0x24abc6)
                #21 0x00007f6b1a24b287 slot_tp_call (libpython3.11.so.1.0 + 0x24b287)
                #22 0x00007f6b1a24ba2e PyObject_Call (libpython3.11.so.1.0 + 0x24ba2e)
                #23 0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #24 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #25 0x00007f6b1a24abc6 _PyObject_FastCallDictTstate (libpython3.11.so.1.0 + 0x24abc6)
                #26 0x00007f6b1a24b287 slot_tp_call (libpython3.11.so.1.0 + 0x24b287)
                #27 0x00007f6b1a20160d _PyObject_MakeTpCall (libpython3.11.so.1.0 + 0x20160d)
                #28 0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #29 0x00007f6b1a32bd3c _PyEval_Vector.constprop.0 (libpython3.11.so.1.0 + 0x32bd3c)
                #30 0x00007f6b1a32beda PyEval_EvalCode (libpython3.11.so.1.0 + 0x32beda)
                #31 0x00007f6b1a356ab0 run_mod (libpython3.11.so.1.0 + 0x356ab0)
                #32 0x00007f6b1a3767f2 _PyRun_SimpleFileObject (libpython3.11.so.1.0 + 0x3767f2)
                #33 0x00007f6b1a377091 _PyRun_AnyFileObject (libpython3.11.so.1.0 + 0x377091)
                #34 0x00007f6b1a3799af Py_RunMain (libpython3.11.so.1.0 + 0x3799af)
                #35 0x00007f6b19d5910e __libc_start_call_main (libc.so.6 + 0x2a10e)
                #36 0x00007f6b19d591c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                #37 0x0000000000401075 _start (python3.11 + 0x1075)
                
                Stack trace of thread 68696:
                #0  0x00007f6b19e39206 epoll_wait (libc.so.6 + 0x10a206)
                #1  0x00007f6b192bd6ea select_epoll_poll (select.cpython-311-x86_64-linux-gnu.so + 0x36ea)
                #2  0x00007f6b1a240a72 method_vectorcall_FASTCALL_KEYWORDS (libpython3.11.so.1.0 + 0x240a72)
                #3  0x00007f6b1a25adf3 PyObject_Vectorcall (libpython3.11.so.1.0 + 0x25adf3)
                #4  0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #5  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #6  0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #7  0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #8  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #9  0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #10 0x00007f6b1a24a003 thread_run (libpython3.11.so.1.0 + 0x24a003)
                #11 0x00007f6b1a10e582 pythread_wrapper (libpython3.11.so.1.0 + 0x10e582)
                #12 0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #13 0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68697:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68699:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68698:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68700:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68703:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68757:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68756:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68754:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68705:
                #0  0x00007f6b19db9c5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f6b19dc4e80 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x95e80)
                #2  0x00007f6b1a1304d5 PyThread_acquire_lock_timed (libpython3.11.so.1.0 + 0x1304d5)
                #3  0x00007f6b18f2678b _queue_SimpleQueue_get_impl (_queue.cpython-311-x86_64-linux-gnu.so + 0x278b)
                #4  0x00007f6b18f26998 _queue_SimpleQueue_get (_queue.cpython-311-x86_64-linux-gnu.so + 0x2998)
                #5  0x00007f6b1a240c08 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.11.so.1.0 + 0x240c08)
                #6  0x00007f6b1a25adf3 PyObject_Vectorcall (libpython3.11.so.1.0 + 0x25adf3)
                #7  0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #8  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #9  0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #10 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #11 0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #12 0x00007f6b1a24a003 thread_run (libpython3.11.so.1.0 + 0x24a003)
                #13 0x00007f6b1a10e582 pythread_wrapper (libpython3.11.so.1.0 + 0x10e582)
                #14 0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #15 0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68752:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68701:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68702:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68748:
                #0  0x00007f6b19db9c5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f6b19dc4256 __new_sem_wait_slow64 (libc.so.6 + 0x95256)
                #2  0x00007f6b1a13052d PyThread_acquire_lock_timed (libpython3.11.so.1.0 + 0x13052d)
                #3  0x00007f6b1a36e3a9 acquire_timed (libpython3.11.so.1.0 + 0x36e3a9)
                #4  0x00007f6b1a36e8bd lock_PyThread_acquire_lock (libpython3.11.so.1.0 + 0x36e8bd)
                #5  0x00007f6b1a240ecd method_vectorcall_VARARGS_KEYWORDS (libpython3.11.so.1.0 + 0x240ecd)
                #6  0x00007f6b1a25adf3 PyObject_Vectorcall (libpython3.11.so.1.0 + 0x25adf3)
                #7  0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #8  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #9  0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #10 0x00007f6b1a24a003 thread_run (libpython3.11.so.1.0 + 0x24a003)
                #11 0x00007f6b1a10e582 pythread_wrapper (libpython3.11.so.1.0 + 0x10e582)
                #12 0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #13 0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68762:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68761:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68760:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68753:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68704:
                #0  0x00007f6b19db9c5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f6b19dc4e80 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x95e80)
                #2  0x00007f6b1a1304d5 PyThread_acquire_lock_timed (libpython3.11.so.1.0 + 0x1304d5)
                #3  0x00007f6b18f2678b _queue_SimpleQueue_get_impl (_queue.cpython-311-x86_64-linux-gnu.so + 0x278b)
                #4  0x00007f6b18f26998 _queue_SimpleQueue_get (_queue.cpython-311-x86_64-linux-gnu.so + 0x2998)
                #5  0x00007f6b1a240c08 method_vectorcall_FASTCALL_KEYWORDS_METHOD (libpython3.11.so.1.0 + 0x240c08)
                #6  0x00007f6b1a25adf3 PyObject_Vectorcall (libpython3.11.so.1.0 + 0x25adf3)
                #7  0x00007f6b1a0f7c5c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xf7c5c)
                #8  0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #9  0x00007f6b1a0fa99c _PyEval_EvalFrameDefault (libpython3.11.so.1.0 + 0xfa99c)
                #10 0x00007f6b1a32b61a _PyEval_Vector (libpython3.11.so.1.0 + 0x32b61a)
                #11 0x00007f6b1a24ec34 method_vectorcall (libpython3.11.so.1.0 + 0x24ec34)
                #12 0x00007f6b1a24a003 thread_run (libpython3.11.so.1.0 + 0x24a003)
                #13 0x00007f6b1a10e582 pythread_wrapper (libpython3.11.so.1.0 + 0x10e582)
                #14 0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #15 0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68750:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68751:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68759:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68758:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68749:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68755:
                #0  0x00007f6b19e36d1d syscall (libc.so.6 + 0x107d1d)
                #1  0x00007f6ad0e011d1 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x4011d1)
                #2  0x00007f6ad0abbba9 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbbba9)
                #3  0x00007f6ad0abb591 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0xbb591)
                #4  0x00007f6ad0db8622 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3b8622)
                #5  0x00007f6ad0dbba9a n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bba9a)
                #6  0x00007f6ad0dbcd56 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x3bcd56)
                #7  0x00007f6ad0e18975 n/a (tokenizers.cpython-311-x86_64-linux-gnu.so + 0x418975)
                #8  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                
                Stack trace of thread 68763:
                #0  0x00007f6b176bc0ce gomp_barrier_wait_end (libgomp.so.1 + 0x230ce)
                #1  0x00007f6b176b9728 gomp_thread_start (libgomp.so.1 + 0x20728)
                #2  0x00007f6b19dbd272 start_thread (libc.so.6 + 0x8e272)
                #3  0x00007f6b19e38c24 __clone (libc.so.6 + 0x109c24)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 14.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11...
(No debugging symbols found in /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11)

warning: Can't open file /dev/shm/sem.KtzADj (deleted) during file-backed mapping note processing
[New LWP 68735]
[New LWP 68694]
[New LWP 68691]
[New LWP 68696]
[New LWP 68697]
[New LWP 68699]
[New LWP 68698]
[New LWP 68700]
[New LWP 68703]
[New LWP 68757]
[New LWP 68756]
[New LWP 68754]
[New LWP 68705]
[New LWP 68752]
[New LWP 68701]
[New LWP 68702]
[New LWP 68748]
[New LWP 68762]
[New LWP 68761]
[New LWP 68760]
--Type <RET> for more, q to quit, c to continue without paging--
[New LWP 68753]
[New LWP 68704]
[New LWP 68750]
[New LWP 68751]
[New LWP 68759]
[New LWP 68758]
[New LWP 68749]
[New LWP 68755]
[New LWP 68763]

[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libthread_db.so.1".
Core was generated by `/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 /nix/'.
Program terminated with signal SIGFPE, Arithmetic exception.
#0  0x00007f6ac2ff60b4 in gemm_driver.isra () from /nix/store/c2f2cvh74ynpf06ymbkj85c2405w99qz-openblas-0.3.27/lib/libopenblas.so.0
[Current thread is 1 (Thread 0x7f6a1b43f6c0 (LWP 68735))]
(gdb)
```
 (gdb) bt
```
(gdb) bt
#0  0x00007f6ac2ff60b4 in gemm_driver.isra () from /nix/store/c2f2cvh74ynpf06ymbkj85c2405w99qz-openblas-0.3.27/lib/libopenblas.so.0
#1  0x00007f6ac2ff6513 in sgemm_thread_tn () from /nix/store/c2f2cvh74ynpf06ymbkj85c2405w99qz-openblas-0.3.27/lib/libopenblas.so.0
#2  0x00007f6ac2f111d5 in sgemm_ () from /nix/store/c2f2cvh74ynpf06ymbkj85c2405w99qz-openblas-0.3.27/lib/libopenblas.so.0
#3  0x00007f6a770ae5b9 in at::native::cpublas::gemm(at::native::TransposeType, at::native::TransposeType, long, long, long, float, float const*, long, float const*, long, float, float*, long) ()
   from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#4  0x00007f6a771e976b in at::native::addmm_impl_cpu_(at::Tensor&, at::Tensor const&, at::Tensor, at::Tensor, c10::Scalar const&, c10::Scalar const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#5  0x00007f6a771ea03a in at::native::structured_addmm_out_cpu::impl(at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&, at::Tensor const&) ()
   from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#6  0x00007f6a7810be3c in at::(anonymous namespace)::wrapper_CPU_addmm(at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&) ()
   from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#7  0x00007f6a7810bec0 in c10::impl::wrap_kernel_functor_unboxed_<c10::impl::detail::WrapFunctionIntoFunctor_<c10::CompileTimeFunctionPointer<at::Tensor (at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&), &at::(anonymous namespace)::wrapper_CPU_addmm>, at::Tensor, c10::guts::typelist::typelist<at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&> >, at::Tensor (at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&)>::call(c10::OperatorKernel*, c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#8  0x00007f6a77980da7 in at::_ops::addmm::redispatch(c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&) ()
   from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#9  0x00007f6a79aa0ed9 in torch::autograd::VariableType::(anonymous namespace)::addmm(c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&) ()
   from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#10 0x00007f6a79aa18c2 in c10::impl::wrap_kernel_functor_unboxed_<c10::impl::detail::WrapFunctionIntoFunctor_<c10::CompileTimeFunctionPointer<at::Tensor (c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&), &torch::autograd::VariableType::(anonymous namespace)::addmm>, at::Tensor, c10::guts::typelist::typelist<c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&> >, at::Tensor (c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&)>::call(c10::OperatorKernel*, c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&) ()
   from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#11 0x00007f6a779f7d01 in at::_ops::addmm::call(at::Tensor const&, at::Tensor const&, at::Tensor const&, c10::Scalar const&, c10::Scalar const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#12 0x00007f6a771cedcc in at::native::_flatten_nd_linear(at::Tensor const&, at::Tensor const&, at::Tensor const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#13 0x00007f6a771cfdf3 in at::native::linear(at::Tensor const&, at::Tensor const&, std::optional<at::Tensor> const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#14 0x00007f6a7841ebc6 in c10::impl::wrap_kernel_functor_unboxed_<c10::impl::detail::WrapFunctionIntoFunctor_<c10::CompileTimeFunctionPointer<at::Tensor (at::Tensor const&, at::Tensor const&, std::optional<at::Tensor> const&), &at::(anonymous namespace)::(anonymous namespace)::wrapper_CompositeImplicitAutograd__linear>, at::Tensor, c10::guts::typelist::typelist<at::Tensor const&, at::Tensor const&, std::optional<at::Tensor> const&> >, at::Tensor (at::Tensor const&, at::Tensor const&, std::optional<at::Tensor> const&)>::call(c10::OperatorKernel*, c10::DispatchKeySet, at::Tensor const&, at::Tensor const&, std::optional<at::Tensor> const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#15 0x00007f6a779e0084 in at::_ops::linear::call(at::Tensor const&, at::Tensor const&, std::optional<at::Tensor> const&) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
#16 0x00007f6a822562b2 in torch::autograd::THPVariable_linear(_object*, _object*, _object*) () from /nix/store/sqgn8k5ghs9bw9r7sxh2mwx7ix9vzdr4-python3.11-torch-2.3.1/lib/python3.11/site-packages/torch/lib/libtorch_python.so
#17 0x00007f6b1a24a839 in cfunction_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#18 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#19 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#20 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#21 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#22 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#23 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#24 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
--Type <RET> for more, q to quit, c to continue without paging-- c
#25 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#26 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#27 0x00007f6b1a24abc6 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#28 0x00007f6b1a24b287 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#29 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#30 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#31 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#32 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#33 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#34 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#35 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#36 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#37 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#38 0x00007f6b1a24abc6 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#39 0x00007f6b1a24b300 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#40 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#41 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#42 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#43 0x00007f6b1a24eb98 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#44 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#45 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#46 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#47 0x00007f6b1a24eb98 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#48 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#49 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#50 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#51 0x00007f6b1a24ac75 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#52 0x00007f6b1a24b287 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#53 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#54 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#55 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#56 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#57 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#58 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#59 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#60 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#61 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#62 0x00007f6b1a24abc6 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#63 0x00007f6b1a24b300 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#64 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#65 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#66 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#67 0x00007f6b1a24eb98 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#68 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#69 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#70 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#71 0x00007f6b1a24eb98 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#72 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#73 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#74 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#75 0x00007f6b1a24ac75 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#76 0x00007f6b1a24b287 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#77 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#78 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#79 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#80 0x00007f6b1a24eb98 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#81 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#82 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#83 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#84 0x00007f6b1a24eb98 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#85 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#86 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#87 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#88 0x00007f6b1a24ac75 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#89 0x00007f6b1a24b287 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#90 0x00007f6b1a24ba2e in PyObject_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#91 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#92 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#93 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#94 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#95 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#96 0x00007f6b1a24eaf3 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#97 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#98 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#99 0x00007f6b1a24abc6 in _PyObject_FastCallDictTstate () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#100 0x00007f6b1a24b287 in slot_tp_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#101 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#102 0x00007f6b1a0f7c5c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#103 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#104 0x00007f6b1a2341d8 in _PyVectorcall_Call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#105 0x00007f6b1a31861d in partial_call () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#106 0x00007f6b1a20160d in _PyObject_MakeTpCall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#107 0x00007f6b1a201947 in context_run () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#108 0x00007f6b1a1661f2 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#109 0x00007f6b1a0fa99c in _PyEval_EvalFrameDefault () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#110 0x00007f6b1a32b61a in _PyEval_Vector () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#111 0x00007f6b1a24ec34 in method_vectorcall () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#112 0x00007f6b1a24a003 in thread_run () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#113 0x00007f6b1a10e582 in pythread_wrapper () from /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/libpython3.11.so.1.0
#114 0x00007f6b19dbd272 in start_thread () from /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libc.so.6
#115 0x00007f6b19e38c24 in clone () from /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libc.so.6
```
