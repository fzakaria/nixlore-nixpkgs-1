From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-15 - last for 24.05
Date: Thu, 16 May 2024 22:44:15 +0000
Message-ID: <312133.c2116321039@nixpkgs.nixlore.dev>
In-Reply-To: <312133@nixpkgs.nixlore.dev>
References: <312133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312133#issuecomment-2116321039
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libjpeg-turbo 3.0.3 upgrade breaks rawtherapee, which breaks photoprism. 

```
[100%] Linking CXX executable rawtherapee
/nix/store/c3vg6xnafaz7pqv9g6di3az8qsl9cq41-binutils-2.41/bin/ld: ../rtengine/librtengine.a(jdatasrc.cc.o): in function `my_jpeg_std_error':
jdatasrc.cc:(.text+0x545): undefined reference to `jpeg_std_message_table'
collect2: error: ld returned 1 exit status
make[2]: *** [rtgui/CMakeFiles/rth.dir/build.make:2692: rtgui/rawtherapee] Error 1
make[1]: *** [CMakeFiles/Makefile2:191: rtgui/CMakeFiles/rth.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

https://github.com/libjpeg-turbo/libjpeg-turbo/issues/763

https://github.com/Beep6581/RawTherapee/issues/7074
