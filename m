From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db4: fix configure with llvm
Date: Wed, 03 Jul 2024 21:53:39 +0000
Message-ID: <320187.c2207375369@nixpkgs.nixlore.dev>
In-Reply-To: <320187@nixpkgs.nixlore.dev>
References: <320187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320187#issuecomment-2207375369
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue here is the configure test is using exit but not including the correct header file, thus causing the test to fail.
```
configure:21863: clang -o conftest -O3   -D_GNU_SOURCE -D_REENTRANT  conftest.c  >&5
conftest.c:52:2: error: call to undeclared library function 'exit' with type 'void (int) __attribute__((noreturn))'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   52 |         exit (
      |         ^
conftest.c:52:2: note: include the header <stdlib.h> or explicitly provide a declaration for 'exit'
```
there is already a patch to dist/aclocal/mutex.m4 to fix a similar issue -- no return type for function definition -- and can be modified to just change the exit -> return.

eg:
```diff
diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch
index 0aff87682037..3f614363af80 100644
--- a/pkgs/development/libraries/db/clang-4.8.patch
+++ b/pkgs/development/libraries/db/clang-4.8.patch
@@ -153,7 +153,7 @@ diff -ur a/dist/aclocal/clock.m4 b/dist/aclocal/clock.m4
 diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
 --- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
 +++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
-@@ -4,6 +4,7 @@
+@@ -4,12 +4,13 @@
  AC_DEFUN(AM_PTHREADS_SHARED, [
  AC_TRY_RUN([
  #include <pthread.h>
@@ -161,7 +161,23 @@ diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
  main() {
  	pthread_cond_t cond;
  	pthread_mutex_t mutex;
-@@ -46,6 +47,7 @@
+ 	pthread_condattr_t condattr;
+ 	pthread_mutexattr_t mutexattr;
+-	exit (
++	return (
+ 	pthread_condattr_init(&condattr) ||
+ 	pthread_condattr_setpshared(&condattr, PTHREAD_PROCESS_SHARED) ||
+ 	pthread_mutexattr_init(&mutexattr) ||
+@@ -29,7 +30,7 @@ AC_TRY_LINK([
+ 	pthread_mutex_t mutex;
+ 	pthread_condattr_t condattr;
+ 	pthread_mutexattr_t mutexattr;
+-	exit (
++	return (
+ 	pthread_condattr_init(&condattr) ||
+ 	pthread_condattr_setpshared(&condattr, PTHREAD_PROCESS_SHARED) ||
+ 	pthread_mutexattr_init(&mutexattr) ||
+@@ -46,12 +47,13 @@ AC_TRY_LINK([
  AC_DEFUN(AM_PTHREADS_PRIVATE, [
  AC_TRY_RUN([
  #include <pthread.h>
@@ -169,6 +185,22 @@ diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
  main() {
  	pthread_cond_t cond;
  	pthread_mutex_t mutex;
+ 	pthread_condattr_t condattr;
+ 	pthread_mutexattr_t mutexattr;
+-	exit (
++	return (
+ 	pthread_condattr_init(&condattr) ||
+ 	pthread_mutexattr_init(&mutexattr) ||
+ 	pthread_cond_init(&cond, &condattr) ||
+@@ -69,7 +71,7 @@ AC_TRY_LINK([
+ 	pthread_mutex_t mutex;
+ 	pthread_condattr_t condattr;
+ 	pthread_mutexattr_t mutexattr;
+-	exit (
++	return (
+ 	pthread_condattr_init(&condattr) ||
+ 	pthread_mutexattr_init(&mutexattr) ||
+ 	pthread_cond_init(&cond, &condattr) ||
 diff -ur a/dist/aclocal/sequence.m4 b/dist/aclocal/sequence.m4
 --- a/dist/aclocal/sequence.m4	1969-12-31 19:00:01.000000000 -0500
 +++ b/dist/aclocal/sequence.m4	2023-06-05 19:14:02.007869956 -0400
```
