From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 1.9.9.2 -> 2.0
Date: Sat, 28 Jun 2025 15:39:27 +0000
Message-ID: <415393.r2968607094@nixpkgs.nixlore.dev>
In-Reply-To: <415393@nixpkgs.nixlore.dev>
References: <415393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415393#pullrequestreview-2968607094
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for taking care of this upgrade, @wegank.

The package builds fine on `x86_64-linux` and `aarch64-linux`, but I left a few suggestions:

I believe that we should build FreeDV with DBus support on Linux so that it can take advantage of RTKit, if available. Setting `dbus` to `null` should work just fine to build it without it, and even if built with DBus support, FreeDV should work just fine if either the bus or RTKit are not available at run‐time.

In addition, upstream has explicitly deprecated PortAudio support on Linux and I think the package should reflect this. We could instead keep the `pulseSupport` option and issue a warning if built on Linux without PulseAudio until it is fully removed by upstream, but I suspect that this is a highly unusual use case we don’t need to support.

Considering that FreeDV supports native audio on Darwin and Windows, I don’t think it makes too much sense to keep the `pulseSupport` option for Darwin. Feel free to keep it, if this is a common use case.

I have looked into enabling the tests, but getting this to work in the build sandbox would probably take quite a bit of effort.
