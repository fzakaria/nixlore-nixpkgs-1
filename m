From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Tue, 10 Nov 2026 13:24:48 +0000
Message-ID: <343470.c6768503599@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6768503599
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you help me understand why overriding a `defcustom` is considered good practice?

There are cases where there is likely one true executable that the user wants to use and the executable is only used inside Emacs.  For those cases, patching it into the elisp pkg makes the elisp pkg config (and thus the Emacs config `emacs.pkgs.withPackages ...`) self-contained and work out-of-the-box.  With this, users do not need to "install" the binary via other means, such as `environment.systemPackages = [ pkgs.foo ]`.

Now I agree that this kind of patch is not suitable for `zig-mode`.  PR to undo the patch is welcome.  WDYT @nagy?

> but not the Rust modes for example

We add this kind of patches case-by-case.  If we do not patch some elisp pkg, it is likely because it is not suitable to do so for that specific pkg or because no one creates a PR to do so.

> I still think it's surprising so many Emacs packages are patched like this

If you see concrete issues for specific pkgs, feel free to share them.  We can undo the patch if needed.
