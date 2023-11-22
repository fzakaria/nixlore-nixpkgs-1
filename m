From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: unbreak
Date: Wed, 22 Nov 2023 16:48:42 +0000
Message-ID: <269211.c1823133747@nixpkgs.nixlore.dev>
In-Reply-To: <269211@nixpkgs.nixlore.dev>
References: <269211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269211#issuecomment-1823133747
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this will not work. The wrapper turns the JS file into an ELF program but ddterm now calls a JS interpreter with the supposed JS file as an argument. That will fail because JS interpreter will not be able to run an ELF program.

Revert and talking to upstream is probably best option. Example from another extension: https://github.com/GSConnect/gnome-shell-extension-gsconnect/commit/71c86dbb1e3434859331de56bbf0bb38560c8baa
