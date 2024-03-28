From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.libiconv: switch to libiconvReal and add to darwin-aliases
Date: Thu, 28 Mar 2024 18:44:58 +0000
Message-ID: <299613.c2025884099@nixpkgs.nixlore.dev>
In-Reply-To: <299613@nixpkgs.nixlore.dev>
References: <299613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299613#issuecomment-2025884099
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like this is the first use of the darwin compatibility abi in libiconv.

I’m not surprised. I added it in anticipation of doing this PR. I originally had it build the compatible ABI unconditionally on Darwin, but it was desired to keep the upstream one the default so that `libiconvReal` would still correspond to it, so the feature flag was added.

> I think that the substituteInPlace should be changed to replace-fail .

I can add it as clean up when I get home.

> looking over the headers it seems that defining LIBICONV_PLUG almost has the same effect except that the extensions are not defined.

I think I looked at that, but it didn’t do what we need. Darwin needs a stand alone build with system symbol names (for compatibility with what Apple ships). It also needs to reexport `libcharset.dylib`, which is a platform peculiarity due to a historical accident.
