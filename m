From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build on aarch64-darwin
Date: Thu, 27 Jun 2024 21:39:43 +0000
Message-ID: <322988.c2195705704@nixpkgs.nixlore.dev>
In-Reply-To: <322988@nixpkgs.nixlore.dev>
References: <322988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322988#issuecomment-2195705704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no, a sandboxing issue, more likely.
```
GLib-GIO:ERROR:../gio/tests/gsocketclient-slow.c:231:test_connection_failed: assertion failed (local_error == (g-io-error-quark, 39)): Could not connect to localhost: Can't assign requested address (g-io-error-quark, 0)
```

My check was on a machine with defaults (without sandboxing).
