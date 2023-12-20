From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Wed, 20 Dec 2023 16:20:34 +0000
Message-ID: <265783.c1864769309@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1864769309
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patch` is a useless attribute afaik. Changing the name to that was essentially the same as removing the `postPatch` altogether.

The error makes sense to me: the `postPatch` is being carried forward to the fixed-output derivation that grabs the dependencies, but the `nativeBuildInputs` aren't. So there's no `jq` available and it errors when it tries to run the `postPatch`.

What I don't understand is why that *wasn't* happening before.
