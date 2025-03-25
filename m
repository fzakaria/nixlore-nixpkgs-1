From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Tue, 25 Mar 2025 01:43:48 +0000
Message-ID: <392918.c2749824122@nixpkgs.nixlore.dev>
In-Reply-To: <392918@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#issuecomment-2749824122
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of documentation on me. I need to write it, but my time to work on things is limited. When I can, I’ve been focusing on fixing or adding things rather than on documentation.

`mkAppleDerivation` is inspired by the FreeBSD port’s [`mkDerivation`][1] except with some extra magic to deal with replacing Xcode projects with Meson. Maybe once we replace xcbuild with Swift Build we can consider using the upstream Xcode projects, but patching and dealing with them will still really suck (since they don’t usually build outside of Apple).

While the Lix team is set as the maintainers, I assume this will get bumped when the other source releases are bumped? For example, the 15.3 source releases were uploaded a few weeks ago. We’ll be updating those soon. If they included a dtrace update (which they don’t), should dtrace also be updated?

---

@emilazy Any thoughts on the Meson changes? I’m not enthusiastic about having one source release use Meson differently from the others. Should `mkAppleDerivation` learn how to copy a hierarchy over like how this PR is structured? That would allow the other1 source releases to adopt a more idiomatic structure. If so, that’s something we can do as a follow up.

---

1: Except for ld64, which already does that because it’s effectively a fork I maintain out of tree.

[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
