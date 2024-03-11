From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Mon, 11 Mar 2024 21:44:15 +0000
Message-ID: <281710.c1989499612@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-1989499612
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer Are you using a `-bin` variant of Firefox, whether from `nixpkgs` or from https://github.com/mozilla/nixpkgs-mozilla?

The `nativeMessagingHosts` option is passed through to the Firefox wrapper function, which then installs the native messaging host's JSON files in `$out/lib/mozilla/native-messaging-hosts`. However, unpatched versions of Firefox do not actually look there for these files. The `-bin` variants are unpatched.

However, all versions of Firefox do look in `~/.mozilla/native-messaging-hosts`.
