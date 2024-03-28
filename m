From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 15:56:24 +0000
Message-ID: <299606.c2025560218@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2025560218
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to clarify -- do you mean "require" for purity? Or for functionality? The specific function I'm referring to is _only_ for calling `strip` (not any other external tool), which is based on a runtime `PATH` lookup already.

A hardcoded reference to `/usr/bin` would introduce an impurity. Instead of picking up the `strip` from the stdenv or `nix-shell`, it would always try to use the system one first. It would also result in different behavior depending on whether a build is done with sandboxing enabled.

Typically, those kinds of references are patched out in when the derivation builds the package. That’s easy for source builds, but it’s not really possible for binary overlays. It would be better for nixpkgs if both could use a wrapper than ensured a compatible `strip` was always available first in the `PATH`.
