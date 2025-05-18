From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: remove unneeded dependencies
Date: Sun, 18 May 2025 04:48:55 +0000
Message-ID: <407724.c2888767362@nixpkgs.nixlore.dev>
In-Reply-To: <407724@nixpkgs.nixlore.dev>
References: <407724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407724#issuecomment-2888767362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced `binaryWrapper` with `autoPatchElfHook` (makes the derivation better overridable) which led me to add the required `libgcc` dependency to `buildInputs` (g++ meant that of course)  I also removed the extraneous `postPatch` attribute override in `openh264-241`. 

@jchv let me know if there's any additional changes to make or if any regressions appear. Otherwise, this seems ready for merging.

Another question: should ruffle updates be backported to NixOS stable?
