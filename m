From: "danobi" <danobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Thu, 30 May 2024 22:39:58 +0000
Message-ID: <315214.c2140961972@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2140961972
X-GitHub-Login: danobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the log (via `nix log /nix/store/2033wdzw97yc2j0s51fa1q6max99i6a3-lldb-18.1.5-lib/lib/liblldb.so.18.1`), I see this cmake log:

```
-- Set non-toolchain portion of runtime path of "/nix/store/2033wdzw97yc2j0s51fa1q6max99i6a3-lldb-18.1.5-lib/lib/liblldb.so.18.1.5" to "/nix/store/xpw2cabpd7vg67gakv727rz0gz9k84dy-llvm-18.1.5-lib/lib:$ORIGIN/../../../../lib"
```

So cmake is setting $ORIGIN
