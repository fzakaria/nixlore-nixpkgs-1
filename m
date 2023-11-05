From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc bump causes reproducible buffer overflow in privoxy with minimal socks4 config
Date: Sun, 05 Nov 2023 17:28:55 +0000
Message-ID: <265654.c1793798023@nixpkgs.nixlore.dev>
In-Reply-To: <265654@nixpkgs.nixlore.dev>
References: <265654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265654#issuecomment-1793798023
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that makes sense! I'm currently believing that the issue is caused by [this](https://www.privoxy.org/gitweb/?p=privoxy.git;a=blob;f=gateway.c;h=a842c07dec2e61205f24451178e1d31025ca9c26;hb=HEAD#l840) call to strlcpy() in the Privoxy source. But I didn't verify this hypothesis yet and need to run now.

**Update:** That's confirmed. Removing this call gets rid of the fortify-caused abort. The compiler warning is also interesting:

```
gateway.c: In function 'socks4_connect':
gateway.c:840:4: warning: 'strlcpy' writing 4988 bytes into a region of size 1 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
  840 |    strlcpy(&(c->userid), socks_userid, sizeof(buf) - sizeof(struct socks_op));
      |    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gateway.c:112:9: note: destination object 'userid' of size 1
  112 |    char userid;               /* first byte of userid */
      |         ^~~~~~
```

On inspection, the buffer is actually large enough, but this fact is not properly detected.

**Update:** I intend to change `&(c->userid)` into `buf + offsetof(struct socks_op, userid)` (in [line 840 of the linked gateway.c](https://www.privoxy.org/gitweb/?p=privoxy.git;a=blob;f=gateway.c;h=a842c07dec2e61205f24451178e1d31025ca9c26;hb=HEAD#l840)). This convinces gcc that there is enough space for the strlcpy() operation. It should semantically be the same (note that `c` and `buf` point to the same location, they just differ in their types). I welcome comments regarding this proposed fix, will then take care of upstream reporting and submitting an interim pull request.
