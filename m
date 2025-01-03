From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.copilot: bump and fix
Date: Fri, 03 Jan 2025 08:24:51 +0000
Message-ID: <370235.c2568844004@nixpkgs.nixlore.dev>
In-Reply-To: <370235@nixpkgs.nixlore.dev>
References: <370235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370235#issuecomment-2568844004
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras: I encountered the problem and [solved it](https://github.com/DamienCassou/emacs.d/commit/28d27eb5a364188deb2cf6380dbb771a4060289d) like this:

```emacs
(use-package no-littering
  :demand t
  :config
  (progn
    ;; no-littering sets the value of `copilot-install-dir' to
    ;; something in ~/.emacs.d/var but I want the default value from
    ;; the `copilot' package instead. This is because the default
    ;; value comes from Nix and points to the installation directory
    ;; of "copilot-node-server". Because `copilot' isn't loaded yet,
    ;; we just delete the variable:
    (makunbound 'copilot-install-dir)
```
