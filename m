From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Add hook for rewriting/filtering URLs
Date: Wed, 04 Jun 2025 10:54:05 +0000
Message-ID: <410186.c2939558888@nixpkgs.nixlore.dev>
In-Reply-To: <410186@nixpkgs.nixlore.dev>
References: <410186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410186#issuecomment-2939558888
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron writes:
> I do wonder if it's not going to be thorough enough for the stated usecase. Will you actually need to reach into the derivation and mutate (say) the environment variables also? I suspect you will, in order to set environment variables needed by proxies and the like.

For proxies and similar we should already be able to pass those in via `impureEnvVars`, shouldn't we?

> If that's the case, you're going to be looking for a heavier hammer than this. We have those hammers! We can make that work!

For now, we're simply looking to do bulk overrides of URLs onto company-internal mirrors, and to do so without causing world rebuilds, or otherwise hacking each individual derivation. What are the hammers you're referring to, and how would those help us here?
