From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libnvme, nvme-cli: 1.4 -> 1.6, 2.4 -> 2.6
Date: Fri, 27 Oct 2023 13:00:39 +0000
Message-ID: <263768.c1782877974@nixpkgs.nixlore.dev>
In-Reply-To: <263768@nixpkgs.nixlore.dev>
References: <263768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263768#issuecomment-1782877974
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED: test/ioctl/libmock-ioctl.so.p/mock.c.o 
gcc -Itest/ioctl/libmock-ioctl.so.p -Itest/ioctl -I../test/ioctl -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu99 -fomit-frame-pointer -D_GNU_SOURCE -include internal/config.h -fPIC -MD -MQ test/ioctl/libmock-ioctl.so.p/mock.c.o -MF test/ioctl/libmock-ioctl.so.p/mock.c.o.d -o test/ioctl/libmock-ioctl.so.p/mock.c.o -c ../test/ioctl/mock.c
../test/ioctl/mock.c:117:5: error: conflicting types for ‘ioctl’; have ‘int(int,  long unsigned int, ...)’
  117 | int ioctl(int fd, unsigned long request, ...)
      |     ^~~~~
In file included from ../test/ioctl/mock.c:9:
/nix/store/qnzi64i0hccghn024klcax1nd31s578f-musl-1.2.3-dev/include/sys/ioctl.h:115:5: note: previous declaration of ‘ioctl’ with type ‘int(int,  int, ...)’
  115 | int ioctl (int, int, ...);
      |     ^~~~~
```

it appears that the mock might need a musl-specific patch...
