From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pygobject3` doesn't really seem to work
Date: Tue, 10 Sep 2024 21:27:06 +0000
Message-ID: <341038.c2342040116@nixpkgs.nixlore.dev>
In-Reply-To: <341038@nixpkgs.nixlore.dev>
References: <341038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341038#issuecomment-2342040116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gobject-introspection` is already propagated by `pygobject3`.

The PR actually narrows the propagation so that only `setupHook` part of `gobject-introspection` introspection is propagated. So it will not help you – in fact, it might break packages relying on `gobject-introspection` itself propagating `glib`.
