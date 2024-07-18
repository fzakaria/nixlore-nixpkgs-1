From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Thu, 18 Jul 2024 17:40:41 +0000
Message-ID: <326819.c2237148309@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2237148309
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I regret that I have to inform you that the `libxcrypt` test failure was caused by a seccomp filter blocking access to the `map_shadow_stack` system call. Since this filter is not present in upstream software, the `hardeningDisable` on libxcrypt can be removed again (and it's stdenv rebuild time once again).
