From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Thu, 25 Jul 2024 17:25:02 +0000
Message-ID: <264126.c2251031229@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2251031229
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I gated the gfan patch behind Clang. As for the Singular `/tmp` cleanup; is there really a downside? A sandboxed build on Linux will get an empty `/tmp`, and nothing will happen. But Darwin sandboxing is funky:
```
# sanity check: does sandboxing work?

$ nix-build --expr 'with import <nixpkgs> {}; runCommand "sandbox-test" {} "mkdir $out; ${curl}/bin/curl -sSf www.google.com > /dev/null"' --option sandbox false --check
checking outputs of '/nix/store/z1z2b1amyj7ppm2dn3yihaxviyfggncp-sandbox-test.drv'...
/nix/store/4bl0wz7nnncrmz53cmhx52vaf2jh6ib5-sandbox-test

$ nix-build --expr 'with import <nixpkgs> {}; runCommand "sandbox-test" {} "mkdir $out; ${curl}/bin/curl -sSf www.google.com > /dev/null"' --option sandbox true --check
checking outputs of '/nix/store/z1z2b1amyj7ppm2dn3yihaxviyfggncp-sandbox-test.drv'...
curl: (6) Could not resolve host: www.google.com
error: builder for '/nix/store/z1z2b1amyj7ppm2dn3yihaxviyfggncp-sandbox-test.drv' failed with exit code 6;
       last 1 log lines:
       > curl: (6) Could not resolve host: www.google.com
       For full logs, run 'nix log /nix/store/z1z2b1amyj7ppm2dn3yihaxviyfggncp-sandbox-test.drv'.

# ok, but does /tmp work?

$ nix-build --expr 'with import <nixpkgs> {}; runCommand "tmp-test" {} "mkdir $out; if [ ! -f /tmp/a ]; then touch /tmp/a; ls -la /tmp/a; else exit 1; fi"' --option sandbox true --check
checking outputs of '/nix/store/mrpgbikniafy8wqxwanr8c36daiz6zsm-tmp-test.drv'...
-rw-r--r-- 1 _nixbld1 wheel 0 Jul 25 17:03 /tmp/a
/nix/store/srci7gj0s8nwaxj4s1npa4nvqc6d0w79-tmp-test

$ nix-build --expr 'with import <nixpkgs> {}; runCommand "tmp-test" {} "mkdir $out; if [ ! -f /tmp/a ]; then touch /tmp/a; ls -la /tmp/a; else exit 1; fi"' --option sandbox true --check
checking outputs of '/nix/store/mrpgbikniafy8wqxwanr8c36daiz6zsm-tmp-test.drv'...
error: builder for '/nix/store/mrpgbikniafy8wqxwanr8c36daiz6zsm-tmp-test.drv' failed with exit code 1
```
See also this [SO](https://stackoverflow.com/a/67607698) answer.

Naturally, this will also fail on any platform where sandboxing is disabled. While I agree that this is a hack and not ideal (Singular should be using $TMPDIR), it seems much less intrusive then patching Singular (and someone is already trying to fix this [upstream](https://github.com/Singular/Singular/issues/1137)).
