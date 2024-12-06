From: "jee-mj" <jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.4.1 -> 2.4.2
Date: Fri, 06 Dec 2024 03:04:20 +0000
Message-ID: <360507.c2522023013@nixpkgs.nixlore.dev>
In-Reply-To: <360507@nixpkgs.nixlore.dev>
References: <360507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360507#issuecomment-2522023013
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's quite strange indeed. I've been getting build errors the last week.

```
error: builder for '/nix/store/ynj4snsrq3cq65cv2v173a8r2gl66k1v-mixxx-2.4.2.drv' failed with exit code 2;
       last 25 log lines:
       >
       >   shutting down connection #0
       >
       >
       >
       >           --- LOG END ---
       >           error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libdjinterop_0.22.1.orig.tar.gz' failed
       >           status_code: 6
       >           status_string: "Could not resolve hostname"
       >           log:
       >           --- LOG BEGIN ---
       >           Could not resolve host: launchpad.net
       >
       >   shutting down connection #0
       >
       >
       >
       >           --- LOG END ---
       >
       >
       >
       > 
       > make[2]: *** [CMakeFiles/libdjinterop.dir/build.make:99: libdjinterop-prefix/src/libdjinterop-stamp/libdjinterop-download] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:339: CMakeFiles/libdjinterop.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/ynj4snsrq3cq65cv2v173a8r2gl66k1v-mixxx-2.4.2.drv'.
```
```
-- Using src='https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz'
-- Using src='https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libdjinterop_0.22.1.>
-- Retry after 15 seconds (attempt #4) ...
-- Using src='https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz'
-- Using src='https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libdjinterop_0.22.1.>
-- Retry after 60 seconds (attempt #5) ...
-- Using src='https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz'
-- Using src='https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libdjinterop_0.22.1.>
CMake Error at libdjinterop-stamp/download-libdjinterop.cmake:163 (message):
  Each download failed!

    error: downloading 'https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libd>
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: launchpad.net

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libd>
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: launchpad.net

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libd>
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: launchpad.net

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libd>
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: launchpad.net

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libd>
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: launchpad.net

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://github.com/xsco/libdjinterop/archive/refs/tags/0.22.1.tar.gz' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com

  shutting down connection #0



          --- LOG END ---
          error: downloading 'https://launchpad.net/~xsco/+archive/ubuntu/djinterop/+sourcefiles/libdjinterop/0.22.1-0ubuntu1/libd>
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: launchpad.net

  shutting down connection #0



          --- LOG END ---
          
    


make[2]: *** [CMakeFiles/libdjinterop.dir/build.make:99: libdjinterop-prefix/src/libdjinterop-stamp/libdjinterop-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:339: CMakeFiles/libdjinterop.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
