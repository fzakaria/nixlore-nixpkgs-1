From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lksctp-tools: change hash after retag
Date: Wed, 25 Sep 2024 05:29:25 +0000
Message-ID: <344326.c2373055191@nixpkgs.nixlore.dev>
In-Reply-To: <344326@nixpkgs.nixlore.dev>
References: <344326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344326#issuecomment-2373055191
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the diffoscope says this:

```
$ diffoscope before/ after/
--- before/
+++ after/
│   --- before/ChangeLog
├── +++ after/ChangeLog
│ @@ -1,12 +1,20 @@
│ -Version 1.0.19 of the Developers' Release of the SCTP
│ +Version 1.0.20 of the Developers' Release of the SCTP
│  Linux Kernel Implementation is available from
│
│          http://www.kernel.org
│
│ +lksctp-1.0.20: Sun Sep 22 16:08:56 EDT 2024
│ +T:APP         Replace use of deprecated gethostbyname with getaddrinfo
│ +T:APP         Check strdup return in append_addr
│ +T:LIB         Define cmsg array with correct size in sendv and recvv
│ +T:LIB         zero-initialize sinfo_assoc_id in sctp_rcvmsg
│ +T:LIB         Man page updates
│ +T:TEST        Add a test case for RE_CONFIG and interleaving
│ +
│  lksctp-1.0.19: Wed Apr 28 02:51:29 PM -03 2021
│  T:LIB         Fixes ignored parameter on sctp_sendv
│  T:LIB         Man page updates
│  T:BUILD       Fix hardcoded version for libsctp and libwithsctp
│  T:BUILD       Various fixes for CI integration
│  T:BUILD       Fix netinet/sctp.h not being installed
│  T:TEST        Various fixes
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │
│ │ -  Size: 49739      Blocks: 104        IO Block: 4096   regular file
│ │ +  Size: 50125      Blocks: 104        IO Block: 4096   regular file
│ │  Device: 0,31       Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│   --- before/configure.ac
├── +++ after/configure.ac
│ @@ -9,20 +9,20 @@
│  dnl      - Initial packaging
│
│  dnl Package info
│  dnl (CONFIG_AUX_DIR is for putting stuff in $TOPSRCDIR/bin, so we
│  dnl reduce clutter in the root; if we put it below AM_INIT_AUTOMAKE,
│  dnl configure will fail ...)
│
│ -AC_INIT([lksctp-tools], [1.0.19], [], [], [http://www.lksctp.org/])
│ +AC_INIT([lksctp-tools], [1.0.20], [], [], [http://www.lksctp.org/])
│  AC_SUBST(LIBSCTP_CURRENT, 1)
│ -AC_SUBST(LIBSCTP_REVISION, 19)
│ +AC_SUBST(LIBSCTP_REVISION, 20)
│  AC_SUBST(LIBSCTP_AGE, 0)
│  AC_SUBST(LIBWITHSCTP_CURRENT, 1)
│ -AC_SUBST(LIBWITHSCTP_REVISION, 19)
│ +AC_SUBST(LIBWITHSCTP_REVISION, 20)
│  AC_SUBST(LIBWITHSCTP_AGE, 0)
│
│  AC_CONFIG_AUX_DIR(bin)
│  AC_CONFIG_SRCDIR([src/apps/sctp_darn.c])
│  AC_CONFIG_HEADERS([config.h])
│  AC_CONFIG_MACRO_DIR([m4])
│  AC_REVISION($Revision: 1.1.1.2 $)
│   --- before/src
├── +++ after/src
│ │   --- before/src/lib
│ ├── +++ after/src/lib
│ │ │   --- before/src/lib/recvmsg.c
│ │ ├── +++ after/src/lib/recvmsg.c
│ │ │ @@ -82,14 +82,19 @@
│ │ │           *fromlen = inmsg.msg_namelen;
│ │ │   if (msg_flags)
│ │ │           *msg_flags = inmsg.msg_flags;
│ │ │
│ │ │   if (!sinfo)
│ │ │           return error;
│ │ │
│ │ │ + /* zero-initialize sctp_assoc_id, as the kernel always uses sctp_assoc_id > 0
│ │ │ +  * and hence the caller can check for sinfo_assoc_id != 0 to determine if the kernel
│ │ │ +  * actually provided a SCPT_SNDRCV cmsg below. */
│ │ │ + sinfo->sinfo_assoc_id = 0;
│ │ │ +
│ │ │   for (cmsg = CMSG_FIRSTHDR(&inmsg); cmsg != NULL;
│ │ │                            cmsg = CMSG_NXTHDR(&inmsg, cmsg)){
│ │ │           if ((IPPROTO_SCTP == cmsg->cmsg_level) &&
│ │ │               (SCTP_SNDRCV == cmsg->cmsg_type))
│ │ │                   break;
│ │ │   }
│ │ │ ├── stat {}
│ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │
│ │ │ │ -  Size: 5273           Blocks: 16         IO Block: 4096   regular file
│ │ │ │ +  Size: 5518           Blocks: 16         IO Block: 4096   regular file
│ │ │ │  Device: 0,31   Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │
│ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
