From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Fri, 05 Dec 2025 00:10:48 +0000
Message-ID: <333702.c3614806013@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-3614806013
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I’m doing with the Swift rewrite is providing a dev output (if there is none) that vendors the package’s patched source and provides a hook for SwiftPM to use to find and set up its checkout folder.

One issue (from a cache perspective) is that it’s not a FOD, but I don’t think that’s possible in the general case due to being able to do arbitrary things in patch phase. I’d have to require only `src`s and `patches` to make it work (I think).
