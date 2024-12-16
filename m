From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Mon, 16 Dec 2024 11:56:17 +0000
Message-ID: <283431.c2545427063@nixpkgs.nixlore.dev>
In-Reply-To: <283431@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#issuecomment-2545427063
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried building this on the staging branch, where GCC 14 is the new default compiler.
You need to add "-Wno-error=implicit-function-declaration" to CFLAGS, or fix the error by adding the needed includes.
```
[ 86%] Building C object CMakeFiles/decode.dir/dtos.o
/build/gsc-dc6a7be/to_d.c: In function 'to_d':
/build/gsc-dc6a7be/to_d.c:61:16: error: implicit declaration of function 'isspace' [-Wimplicit-function-declaration]
   61 |         while (isspace(*str)) str++;
      |                ^~~~~~~
/build/gsc-dc6a7be/to_d.c:17:1: note: include '<ctype.h>' or provide a declaration of 'isspace'
   16 | #include <string.h>
  +++ |+#include <ctype.h>
   17 | 
/build/gsc-dc6a7be/to_d.c:62:13: error: implicit declaration of function 'ispunct' [-Wimplicit-function-declaration]
   62 |         if (ispunct(*str)) return(-1);
      |             ^~~~~~~
/build/gsc-dc6a7be/to_d.c:62:13: note: include '<ctype.h>' or provide a declaration of 'ispunct'
make[2]: *** [CMakeFiles/gsc.dir/build.make:160: CMakeFiles/gsc.dir/to_d.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/gsc-dc6a7be/decode.c:145:1: error: return type defaults to 'int' [-Wimplicit-int]
  145 | main(argc,argv)
      | ^~~~
/build/gsc-dc6a7be/gsc.c: In function 'prtOs':
/build/gsc-dc6a7be/gsc.c:292:21: warning: too many arguments for format [-Wformat-extra-args]
  292 |     case 13: printf("10.3f", a->epoch); break;
      |                     ^~~~~~~
/build/gsc-dc6a7be/decode.c: In function 'main':
/build/gsc-dc6a7be/decode.c:197:27: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
  197 |                 for (i=0; read(fp,c,12) == 12; i++) {
      |                           ^~~~
      |                           fread
/build/gsc-dc6a7be/gsc.c: At top level:
/build/gsc-dc6a7be/gsc.c:366:1: error: return type defaults to 'int' [-Wimplicit-int]
  366 | main(argc,argv)
      | ^~~~
/build/gsc-dc6a7be/gsc.c: In function 'main':
/build/gsc-dc6a7be/gsc.c:452:20: error: implicit declaration of function 'to_d'; did you mean 'tod'? [-Wimplicit-function-declaration]
  452 |                 if(to_d(line,&da0,&dd0) <0) {
      |                    ^~~~
      |                    tod
/build/gsc-dc6a7be/get_head.c: In function 'get_header':
/build/gsc-dc6a7be/get_head.c:25:13: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
   25 |         if (read(fp,w,4) != 4) return((char *)0);
      |             ^~~~
      |             fread
/build/gsc-dc6a7be/get_head.c: In function 'get_header':
/build/gsc-dc6a7be/get_head.c:25:13: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
   25 |         if (read(fp,w,4) != 4) return((char *)0);
      |             ^~~~
      |             fread
/build/gsc-dc6a7be/gsc.c:626:16: error: implicit declaration of function 'lseek'; did you mean 'fseek'? [-Wimplicit-function-declaration]
  626 |         size = lseek(f2,0L,2);
      |                ^~~~~
      |                fseek
/build/gsc-dc6a7be/gsc.c:629:12: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
  629 |         cc=read(f2,ind2,size);
      |            ^~~~
      |            fread
make[2]: *** [CMakeFiles/decode.dir/build.make:76: CMakeFiles/decode.dir/decode.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/gsc-dc6a7be/gsc.c:633:9: error: implicit declaration of function 'close'; did you mean 'pclose'? [-Wimplicit-function-declaration]
  633 |         close(f2);
      |         ^~~~~
      |         pclose
make[2]: *** [CMakeFiles/gsc.dir/build.make:132: CMakeFiles/gsc.dir/get_head.o] Error 1
/build/gsc-dc6a7be/gsc.c:863:48: warning: format '%ld' expects argument of type 'long int', but argument 2 has type 'int' [-Wformat=]
  863 |                            printf("!....Read %ld bytes (%d records)\n",
      |                                              ~~^
      |                                                |
      |                                                long int
      |                                              %d
  864 |                            size, np);
      |                            ~~~~                 
      |                            |
      |                            int
/build/gsc-dc6a7be/gsc.c:928:42: warning: format '%ld' expects argument of type 'long int', but argument 2 has type 'int' [-Wformat=]
  928 |         if(opt[Ov]) printf("!---Tested %ld stars in %d regions\n",
      |                                        ~~^
      |                                          |
      |                                          long int
      |                                        %d
  929 |             tested, tester);
      |             ~~~~~~                        
      |             |
      |             int
make[2]: *** [CMakeFiles/decode.dir/build.make:104: CMakeFiles/decode.dir/get_head.o] Error 1
make[2]: *** [CMakeFiles/gsc.dir/build.make:76: CMakeFiles/gsc.dir/gsc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:85: CMakeFiles/gsc.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:111: CMakeFiles/decode.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
