From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Sat, 18 Jan 2025 09:55:11 +0000
Message-ID: <355486.c2599652571@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2599652571
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an additional note, the current setup inside devshells (`nix develop ...`) still prevents the execution of certain stubbed tools provided by Xcode, such as `lldb`.

```console
$ command -v xcrun
/nix/store/3bmh81r1bxb168bb273pa964x4nxv4nr-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin/xcrun
```
```console
$ xcrun --find lldb
error: tool 'lldb' not found
```
```console
$ command -v lldb
/usr/bin/lldb
```
```console
$ lldb
error: tool 'lldb' not found
```

Outside of the shell, `lldb` works as expected:
```console
$ xcrun --find lldb
/Applications/Xcode.app/Contents/Developer/usr/bin/lldb
```
```console
$ lldb
(lldb)
```

Cross-referencing:
- https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2598552176
