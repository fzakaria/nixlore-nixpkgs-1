From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add backward compat dir for libstdcxxClang
Date: Mon, 17 Mar 2025 20:37:41 +0000
Message-ID: <355276.c2730838962@nixpkgs.nixlore.dev>
In-Reply-To: <355276@nixpkgs.nixlore.dev>
References: <355276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355276#issuecomment-2730838962
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, although it seems to apply even on Darwin in some cases despite us not passing `-nostdlibinc` there. Maybe there should be an additional conditional for that?

Hmm, I thought that the darwin case would be covered by `useGccForLibs` which excludes darwin. At least in my local testing on darwin it doesn't try to use libstdc++ at all. Actually using `libstdcxxClang` on darwin at all is broken since the compiler wrapper can't find any c++ stdlib :\
