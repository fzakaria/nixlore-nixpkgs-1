From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: clang++ is not able to compile a simple test program.
Date: Mon, 30 Jun 2025 12:06:41 +0000
Message-ID: <421223.c3018902769@nixpkgs.nixlore.dev>
In-Reply-To: <421223@nixpkgs.nixlore.dev>
References: <421223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421223#issuecomment-3018902769
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

You are probably running into issues by installing compilers and other development tools system-wide.

Such tools are not intended to be used in this way on Nix - they are meant to be put in a derivation (which is often one specifically made for `nix-shell`). By omitting this step, you are preventing important features like setup hooks from working correctly.

Please try removing everything development-related from your global system. `flutter` is wrapped with access to all the dependencies it needs.

`flutter` is intended to be used in a derivation as well, but at the time of writing, it may be also be installed system wide. That's more of a coincidence than an intended feature.
