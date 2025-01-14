From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_seahub:_11.0.12_=E2=86=92_12.0.7?=
Date: Tue, 14 Jan 2025 17:15:36 +0000
Message-ID: <373781.c2590609207@nixpkgs.nixlore.dev>
In-Reply-To: <373781@nixpkgs.nixlore.dev>
References: <373781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373781#issuecomment-2590609207
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Doubt
- If fails the nix-build for the older version 11.0.12 and in the latest builds
```
error: implicit declaration of function 'test_object_get_type'; did you mean 'g_object_get_type'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >     7 | #define TEST_OBJECT_TYPE            (test_object_get_type())
       >       |                                      ^~~~~~~~~~~~~~~~~~~~
       > searpc-demo-server.c:43:39: note: in expansion of macro 'TEST_OBJECT_TYPE'
       >    43 |         TestObject *obj=g_object_new (TEST_OBJECT_TYPE, NULL);
       >       |                                       ^~~~~~~~~~~~~~~~
       > make[3]: *** [Makefile:428: searpc-demo-server.o] Error 1
       > make[3]: Leaving directory '/build/source/demo'
       > make[2]: *** [Makefile:351: all] Error 2
       > make[2]: Leaving directory '/build/source/demo'
       > make[1]: *** [Makefile:477: all-recursive] Error 1
       > make[1]: Leaving directory '/build/
```

due to `(test_object_get_type())` and GParameter issue but still it is in production?
