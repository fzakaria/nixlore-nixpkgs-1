From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 20:56:39 +0000
Message-ID: <351977.c2442612890@nixpkgs.nixlore.dev>
In-Reply-To: <351977@nixpkgs.nixlore.dev>
References: <351977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977#issuecomment-2442612890
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffing the configuration file, this is the only change:

```
--- result-old  1970-01-01 03:00:01.000000000 +0300
+++ result      1970-01-01 03:00:01.000000000 +0300
@@ -122,7 +122,7 @@
 #
 CONFIG_BPF_SYSCALL=y
 CONFIG_BPF_JIT=y
-# CONFIG_BPF_JIT_ALWAYS_ON is not set
+CONFIG_BPF_JIT_ALWAYS_ON=y
 CONFIG_BPF_JIT_DEFAULT_ON=y
 CONFIG_BPF_UNPRIV_DEFAULT_OFF=y
 # CONFIG_BPF_PRELOAD is not set
```

Which I fundamentally do not think should be applied without much stronger justification.
