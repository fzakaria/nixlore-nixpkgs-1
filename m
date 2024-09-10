From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pygobject3` doesn't really seem to work
Date: Tue, 10 Sep 2024 17:58:01 +0000
Message-ID: <341038.c2341618710@nixpkgs.nixlore.dev>
In-Reply-To: <341038@nixpkgs.nixlore.dev>
References: <341038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341038#issuecomment-2341618710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need `glib` package if you want to use it through introspection – just like with most other introspected libraries.

---

We have not made `glib` a dependency for `pygobject3` when GLib’s typelibs were moved out of `gobject-introspection` package because I do not think GObject is actually needed for introspected libraries (as evidenced by cairo). Though I acknowledge that it will be required in at least 95% of uses and it does not make much difference to closure size so it is open to re-evaluation.

---

You may also need `gobject-introspection` for the setup-hook that sets `GI_TYPELIB_PATH`. We propagate it from `pygobject3` wholesale (until we manage to get https://github.com/NixOS/nixpkgs/pull/308488 work) but I am not sure how it interacts with `python3.withPackages`.
