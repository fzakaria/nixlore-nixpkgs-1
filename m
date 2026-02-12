From: "mpleune-prattmiller" <mpleune-prattmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Thu, 12 Feb 2026 19:20:00 +0000
Message-ID: <303307.c3892923400@nixpkgs.nixlore.dev>
In-Reply-To: <303307@nixpkgs.nixlore.dev>
References: <303307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303307#issuecomment-3892923400
X-GitHub-Login: mpleune-prattmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran down the whole rabbit hole here, after being confused why most packages built fine behind my corp internet, until finally I ran into ssl cert errors when I used fetchurl with an overridden src and fake hash. Suddenly, no `--insecure` is passed to curl, and instead of the normal "hey hash is wrong, here is what we got", you get a ssl error. I think fetchurl needs to be patched still to properly respect NIX_SSL_CERT_FILE when hashs are set with fakeHash.

Putting this comment here before creating a full issue because it will be some time before I collect enough documentation to open a proper issue.
