From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvino
Date: Sat, 20 Jan 2024 05:04:06 +0000
Message-ID: <282124.c1901752411@nixpkgs.nixlore.dev>
In-Reply-To: <282124@nixpkgs.nixlore.dev>
References: <282124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282124#issuecomment-1901752411
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after fixing the gcc 13 issue, still getting errors like the following:
```
In member function 'operator()',
    inlined from '_FUN' at /build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels.cpp:176:16:
/build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels_simd_impl.hpp:731:23: error: inlining failed in call to 'always_inline' 'splitRowImpl': target specific option mismatch
  731 | CV_ALWAYS_INLINE void splitRowImpl(isa_tag_t, const T* in, std::array<T*, chs>& outs, const int length) {
      |                       ^
/build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels.cpp:178:44: note: called from here
  178 |             splitRowImpl<tag, uint8_t, chs>(t, in, outs, length);
      |                                            ^
In member function 'operator()',
    inlined from '_FUN' at /build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels.cpp:185:16:
/build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels_simd_impl.hpp:731:23: error: inlining failed in call to 'always_inline' 'splitRowImpl': target specific option mismatch
  731 | CV_ALWAYS_INLINE void splitRowImpl(isa_tag_t, const T* in, std::array<T*, chs>& outs, const int length) {
      |                       ^
/build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels.cpp:189:42: note: called from here
  189 |             splitRowImpl<tag, float, chs>(t, inT, outT, length);
      |                                          ^
In member function 'operator()',
    inlined from '_FUN' at /build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels.cpp:176:16:
/build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels_simd_impl.hpp:731:23: error: inlining failed in call to 'always_inline' 'splitRowImpl': target specific option mismatch
  731 | CV_ALWAYS_INLINE void splitRowImpl(isa_tag_t, const T* in, std::array<T*, chs>& outs, const int length) {
      |                       ^
/build/source/src/common/preprocessing/src/ie_preprocess_gapi_kernels.cpp:178:44: note: called from here
  178 |             splitRowImpl<tag, uint8_t, chs>(t, in, outs, length);
      |                                            ^
```
Seems like some issue with passed flags, but I don't think I'll have a chance to dig
