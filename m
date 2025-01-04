From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix consumers clang-19 build
Date: Sat, 04 Jan 2025 10:18:05 +0000
Message-ID: <370547.c2571143363@nixpkgs.nixlore.dev>
In-Reply-To: <370547@nixpkgs.nixlore.dev>
References: <370547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370547#issuecomment-2571143363
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review also succeeds here.

@paparodeo Sorry for not merging this yet! I am in analysis paralysis mode. On the one hand, people including `lcalc/L.h` (or `libLfunction/Lcomplex.h` directly) will see an API change with your patch. The API change is an improvement in principle, since then users won't have an outdated std::complex after importing lcalc (the vendored copy is still accessible via the same typedef), but I worry that Nixpkgs lcalc behaving differently from upstream lcalc is not ideal. I'm definitely overthinking this, since it's likely that only Sage uses the header and this doesn't matter at all.

An alternative which treats libstdc++ and libc++ "equally", in the sense that it replaces the standard library class by the vendored one in both cases, is below. It is "obviously a no-op" on libstdc++, which addresses my concern, but it can be argued that this is bad since the current status quo is bad. Do you have any opinions? I definitely think the patch below is not ideal for upstream, but for us it could fix compilation without breaking API compat with upstream, provided it fixes Sage. Either way, I'll make a decision today, and your feedback is appreciated.
```diff
diff --git a/src/libLfunction/Lcomplex.h b/src/libLfunction/Lcomplex.h
index 363bbf4..ffecd70 100644
--- a/src/libLfunction/Lcomplex.h
+++ b/src/libLfunction/Lcomplex.h
@@ -56,8 +56,11 @@
 #include <cmath>
 #include <sstream>
 
-namespace std
-{
+#ifdef _LIBCPP_VERSION
+_LIBCPP_BEGIN_NAMESPACE_STD
+#else
+namespace std {
+#endif
   // Forward declarations
   template<typename _Tp> class complex;
   template<> class complex<float>;
@@ -1193,6 +1196,10 @@ namespace std
   inline
   complex<long double>::complex(const complex<double>& __z)
   : _M_value(_ComplexT(__z._M_value)) { }
-} // namespace std
+#ifdef _LIBCPP_VERSION
+_LIBCPP_END_NAMESPACE_STD
+#else
+}
+#endif
 
 #endif	/* _CPP_COMPLEX */

```
Edit: Replaced #370545 with the above patch.
