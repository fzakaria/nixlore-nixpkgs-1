From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Fri, 23 May 2025 12:10:34 +0000
Message-ID: <408577.c2904219258@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2904219258
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find, @LordGrimmauld. That code hasn't changed in 9 years. I wonder why we're triggering the bug now and weren't before? There must be something in the way that code is called that changed without breaking any tests (are there tests for this?) and without anyone noticing.

In the original repo, that function looks different than it does here. In fact, it looked different to begin with - it calls a helper function from the SALOME kernel to get the base tmpdir.

I wonder if that function was not being called before?
