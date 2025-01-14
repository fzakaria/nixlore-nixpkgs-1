From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Tue, 14 Jan 2025 16:46:11 +0000
Message-ID: <373316.c2590521225@nixpkgs.nixlore.dev>
In-Reply-To: <373316@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#issuecomment-2590521225
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build failure when building on master: https://paste.fliegendewurst.eu/LyBtYd.log
```
FAILED: libastroterm_lib.a.p/src_core.c.o 
gcc -Ilibastroterm_lib.a.p -I. -I.. -I../include -Idata -I../data -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -DHAVE_ARGTABLE3 -fPIC -MD -MQ libastroterm_lib.a.p/src_core.c.o -MF libastroterm_lib.a.p/src_core.c.o.d -o libastroterm_lib.a.p/src_core.c.o -c ../src/core.c
../src/core.c: In function 'string_to_time':
../src/core.c:493:27: error: implicit declaration of function 'strptime'; did you mean 'strftime'? [-Wimplicit-function-declaration]
  493 |     const char *pointer = strptime(string, "%Y-%m-%dT%H:%M:%S", time);
      |                           ^~~~~~~~
      |                           strftime
../src/core.c:493:27: error: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
```
