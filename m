From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trafficserver: 9.2.5 -> 9.2.6
Date: Thu, 14 Nov 2024 14:55:01 +0000
Message-ID: <355733.rc1842365709@nixpkgs.nixlore.dev>
In-Reply-To: <355733.patch.c3f05c4a15be@nixpkgs.nixlore.dev>
References: <355733@nixpkgs.nixlore.dev> <355733.patch.c3f05c4a15be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355733#discussion_r1842365709
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trafficserver/package.nix b/pkgs/by-name/tr/trafficserver/package.nix

`postPatch` needs to be replaced with this:

```nix
  postPatch = ''
    patchShebangs \
      iocore/aio/test_AIO.sample \
      src/traffic_via/test_traffic_via \
      src/traffic_logstats/tests \
      tools/check-unused-dependencies
  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
    substituteInPlace configure.ac \
      --replace '/usr/include/linux' '${linuxHeaders}/include/linux'
  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
    # 'xcrun leaks' probably requires non-free XCode
    substituteInPlace iocore/net/test_certlookup.cc \
      --replace 'xcrun leaks' 'true'
  '';
```

Here's the diff:

```diff
@@ -93,10 +94,8 @@ stdenv.mkDerivation rec {
       src/traffic_via/test_traffic_via \
       src/traffic_logstats/tests \
       tools/check-unused-dependencies
-
-    substituteInPlace configure --replace '/usr/bin/file' '${file}/bin/file'
   '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace configure \
+    substituteInPlace configure.ac \
       --replace '/usr/include/linux' '${linuxHeaders}/include/linux'
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # 'xcrun leaks' probably requires non-free XCode
```

Since `autoreconfHook` generates the configure script with the correct path to `file`, replacing `/usr/bin/file` is no longer necessary. However, the hardcoded path to `/usr/include/linux` is copied from `configure.ac` to the configure script, so we need to patch that. IIRC, Traffic Server should build without the kernel headers, but it would result in reduced functionality.
