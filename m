From: "peret" <peret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: Fix displaying of results
Date: Mon, 28 Apr 2025 11:05:15 +0000
Message-ID: <392876.c2834882384@nixpkgs.nixlore.dev>
In-Reply-To: <392876@nixpkgs.nixlore.dev>
References: <392876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392876#issuecomment-2834882384
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I still think the change from this PR should be made to the package. I.e. the original squirreldisk code comes with an embedded `pdu` binary and we should use that binary instead of the one from nixpkgs. The current version of squirreldisk works when installed from other sources, it should work the same in nixpkgs, with the pre-packaged `pdu` binary.

Basically, the reason this package is what it is in the first place, is because I didn't know about `autoPatchelfHook` and how to fix pre-packaged binaries when I first submitted it.
