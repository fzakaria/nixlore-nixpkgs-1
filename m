From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 03 Jun 2025 02:17:25 +0000
Message-ID: <395169.c2933131647@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2933131647
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the ignorant here, can someone say why patching the linker used everywhere is the right way to fix a problem that seems to only exist in libgccjit?

The default linker on macOS is ld-prime, but the source to that linker is not available. We use ld64 instead, which is ld-prime’s predecessor. ld-prime drops duplicate rpaths. The patch is making ld64 match ld-prime’s behavior.
