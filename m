From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Wed, 26 Feb 2025 01:37:03 +0000
Message-ID: <377863.c2683676356@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#issuecomment-2683676356
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build of the wrapper if native messaging hosts are being configured:
```
<stdin>: In function 'main':
<stdin>:43:6: error: #error makeCWrapper: Unknown argument --run
<stdin>:44:6: error: #error makeCWrapper: Unknown argument mkdir -p ${MOZ_HOME:-~/.mozilla}/native-messaging-hosts
<stdin>:45:6: error: #error makeCWrapper: Unknown argument --run
<stdin>:46:200: error: unterminated comment
<stdin>:46:6: error: #error makeCWrapper: Unknown argument ln -sfLt ${MOZ_HOME:-~/.mozilla}/native-messaging-hosts /nix/store/0kn2k5v66djm52zrs4rlbl3dhbidalps-tridactyl-native-0.4.1/lib/mozilla/native-messaging-hosts
<stdin>:42:5: error: expected declaration or statement at end of input
```
