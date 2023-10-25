From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Wed, 25 Oct 2023 04:07:56 +0000
Message-ID: <262123.c1778473629@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#issuecomment-1778473629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what the right fix is here.

We probably need to deal with https://github.com/NixOS/nixpkgs/issues/263019 first.

Or at least implement some kind of warning if unspliced dependencies get used.  Otherwise it's extremely difficult to understand what's actually going on.  When unspliced dependencies get into the mix, `mkDerivation` will just randomly use packages from the wrong platform (e.g. you might put something in `nativeBuildInputs`, but `mkDerivation` will use the version of that dependency for the `hostPlatform`).  Until we fix this, sorting out what's really going on is like stumbling around in the dark.
