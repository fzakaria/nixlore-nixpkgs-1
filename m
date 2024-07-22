From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing python dependency for `bashreadline` of `bcc`
Date: Mon, 22 Jul 2024 04:17:28 +0000
Message-ID: <328743.c2242053734@nixpkgs.nixlore.dev>
In-Reply-To: <328743@nixpkgs.nixlore.dev>
References: <328743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328743#issuecomment-2242053734
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't build bash with the built-in readline, you need to hook on libreadline (ldd on bash to get the path)
```
$ ldd $(which bash) | grep libreadline
        libreadline.so.8 => /nix/store/zbrzpn46fkhk61c84w7kd65idrj3pxqp-readline-8.2p10/lib/libreadline.so.8 (0x00007479594f0000)
$ sudo bpftrace -e 'uretprobe:/nix/store/zbrzpn46fkhk61c84w7kd65idrj3pxqp-readline-8.2p10/lib/libreadline.so.8:readline_internal_teardown { printf("%s\n", str(retval)); }'
```
(Note if you upgraded you might have plenty of libreadlines alive in old shells, check /proc/$$/maps if that didn't work)
