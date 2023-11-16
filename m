From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Thu, 16 Nov 2023 23:18:37 +0000
Message-ID: <262131.c1815470439@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1815470439
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally think I have a clue:

Not working / nix built:

```console
$ rust-lldb -o 'break set --name a_function' -o run -o 'source info' -o exit result/bin/foo | tail -n 4
(lldb) source info
Lines found in module `foo
[0x000055555555cc97-0x000055555555ccb1): /build/rpxsrl7l8x2mx06q5g69bmjcd6dgwza3-source/src/main.rs:3:5
(lldb) exit
```

Working / cargo built:

```console
$ rust-lldb -o 'break set --name a_function' -o run -o 'source info' -o exit target/debug/foo | tail -n 4                                                                                               
(lldb) source info
Lines found in module `foo
[0x000055555555caa7-0x000055555555cabc): /tmp/tmp.mNq58GA7gq/src/main.rs:3:5
(lldb) exit
```

So rust-lldb is looking for the source in the build environment, which no longer exists.
