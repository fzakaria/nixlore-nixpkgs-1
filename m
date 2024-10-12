From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] minor updates (2024-09-29)
Date: Sat, 12 Oct 2024 13:35:27 +0000
Message-ID: <345326.c2408568013@nixpkgs.nixlore.dev>
In-Reply-To: <345326@nixpkgs.nixlore.dev>
References: <345326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345326#issuecomment-2408568013
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build pkgs/pkgs-lib/tests/default.nix` fails `test-format-yamlAtoms`:

```
--- /build/.attr-1x6zjlwynnphpbrp081y6p3m6wz9jgpsmk5rkz8h12vyp3a3v8nf   2024-10-12 03:11:24.808309896 +0000
+++ /nix/store/vjyhhpkvr6s4vkxkb0jkxbgppwlxaljp-test-format-yamlAtoms   1970-01-01 00:00:01.000000000 +0000
@@ -1,11 +1,11 @@
 attrs:
-  foo: null
+  foo:
 'false': false
 float: 3.141
 list:
-- null
-- null
-'null': null
+- 
+- 
+'null':
 path: /nix/store/xakpn1b34c5rrq97xnmqrmj2bpz2jfv9-formats.nix
 str: foo
 'true': true

Got different values than expected; diff above.
```

The representation of `null` values changed and they're now missing.

I tried reverting remarshal, we did not update pyyaml. No idea where this is failing.

Caused by the remarshal 0.18.0 update: https://github.com/remarshal-project/remarshal/issues/51
