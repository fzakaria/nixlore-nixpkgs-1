From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-twister: init at 1.0.0
Date: Wed, 14 May 2025 14:42:48 +0000
Message-ID: <403332.c2880512512@nixpkgs.nixlore.dev>
In-Reply-To: <403332@nixpkgs.nixlore.dev>
References: <403332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403332#issuecomment-2880512512
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on Darwin, is that expected?

```
make[3]: Entering directory '/private/tmp/nix-build-taler-twister-1.0.0.drv-0/twister/src/twister'
  CC       taler-twister-service.o
taler-twister-service.c:702:9: error: call to undeclared function 'strchrnul'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  702 |   end = strchrnul (hostname, '/');
      |         ^
taler-twister-service.c:702:9: note: did you mean 'strchr'?
/nix/store/nkyq65sn7dlsy6qwym83zwc5w6kqf0y1-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/string.h:76:7: note: 'strchr' declared here
   76 | char    *strchr(const char *__s, int __c);
      |          ^
taler-twister-service.c:702:7: error: incompatible integer to pointer conversion assigning to 'char *' from 'int' [-Wint-conversion]
  702 |   end = strchrnul (hostname, '/');
      |       ^ ~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
```
