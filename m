From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Thu, 16 Nov 2023 23:28:20 +0000
Message-ID: <262131.c1815491534@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1815491534
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man, what a pain. This seems to work:

```console
$ rust-lldb \
    -o 'break set --name a_function' \
    -o 'settings set target.source-map /build/rpxsrl7l8x2mx06q5g69bmjcd6dgwza3-source /tmp/tmp.mNq58GA7gq' \
    -o run \
    result/bin/foo 
```
