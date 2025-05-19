From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Mon, 19 May 2025 14:52:06 +0000
Message-ID: <408710.c2891330900@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2891330900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only briefly looked through the comment, but shouldn't the reordering already help? You don't need the `false`, correct?

IIUC, by re-ordering, Rust would fallback to the host linker in case the platforms are identical... OK, then you're back to the situation where some other cases might fail silently, but you'd want them to fail loudly.
