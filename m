From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Wed, 14 Aug 2024 12:00:02 +0000
Message-ID: <334216.c2288553277@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2288553277
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking through the build output of `pcsclite` if I build it locally, I can see where the `includedir` is being patched and I think it's omitting the prefix?

https://github.com/NixOS/nixpkgs/blob/1bd503aa21f99634e551fa624d8a1a14ccdf5afc/pkgs/build-support/setup-hooks/multiple-outputs.sh#L178

I'll need to do some `sed` research to decode that expression, but I think this might be responsible for omitting `/PCSC` from the end of the `includedir`...
