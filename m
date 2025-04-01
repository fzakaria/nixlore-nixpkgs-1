From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 01 Apr 2025 15:02:42 +0000
Message-ID: <395169.c2769678006@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2769678006
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm that this package was working before 15.4. Which package should be used instead for darwin systems?

After reviewing the [sources](https://github.com/NixOS/nixpkgs/blob/52faf482a3889b7619003c0daec593a1912fddc1/pkgs/applications/editors/emacs/make-emacs.nix), it seems the plain `emacs` package should  be adecuate. In the Darwin platform, it enables the [withNS](https://github.com/NixOS/nixpkgs/blob/52faf482a3889b7619003c0daec593a1912fddc1/pkgs/applications/editors/emacs/make-emacs.nix#L86) toggle, that adds some macOS-specific [dependencies](https://github.com/NixOS/nixpkgs/blob/52faf482a3889b7619003c0daec593a1912fddc1/pkgs/applications/editors/emacs/make-emacs.nix#L373-L378).

EDIT: It seems that I was wrong, and that the PureGTK (`-pgtk`) variant can also be used in macOS, so to answer your question, you can use either `emacs` or `emacs-pgtk`. The `emacs30-nox` will [disable the `withNS`](https://github.com/NixOS/nixpkgs/blob/52faf482a3889b7619003c0daec593a1912fddc1/pkgs/applications/editors/emacs/make-emacs.nix#L86) toggle, so the macOS-specific depencencies will not be present.

(BTW, NS stands for NeXTSTEP, the precursor of Darwin/macOS.)
