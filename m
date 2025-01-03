From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up remnants of overrideLibcxx
Date: Fri, 03 Jan 2025 18:57:15 +0000
Message-ID: <370673.c2569679103@nixpkgs.nixlore.dev>
In-Reply-To: <370673@nixpkgs.nixlore.dev>
References: <370673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370673#issuecomment-2569679103
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for using `overrideLibcxx` with Swift is due to its support for C++ interoperability. The way the derivation is currently written, it requires using an older Clang release instead of the one in the stdenv. What happens when Swift is linked against libc++15 while the library you’re importing is linked against libc++19? I wouldn’t expect it to work.

I would like to try to remove that limitation (re: Swift and Clang), but that’s just wishful thinking right now.
