From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fhs-bubblewrap: provide session dbus in privateTmp
Date: Sun, 07 Jan 2024 22:37:51 +0000
Message-ID: <279464.c1880200870@nixpkgs.nixlore.dev>
In-Reply-To: <279464@nixpkgs.nixlore.dev>
References: <279464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279464#issuecomment-1880200870
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parsing here doesn't cover the potential cases. In particular, it won't work for `dbus-run-session`:
```console
$ dbus-run-session printenv DBUS_SESSION_BUS_ADDRESS
unix:path=/tmp/dbus-uVdiGZloVh,guid=5fbdec19ce28476fab6c45fc659b271c
```
More generally, the [spec](https://dbus.freedesktop.org/doc/dbus-specification.html#addresses) allows the env var to contain a `;`-separated list of special URI-like structures, with several schemes allowed, and each scheme takes a `,`-separated list of `key=value` pairs, with `%`-encoded characters in the values.
