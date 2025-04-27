From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 12:58:27 +0000
Message-ID: <402115.c2833447015@nixpkgs.nixlore.dev>
In-Reply-To: <402115@nixpkgs.nixlore.dev>
References: <402115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402115#issuecomment-2833447015
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this needed for a specific package in Nixpkgs that depends directly upon `file`?

This is required for `yazi` which depends on `file` to classify zip files for extraction or previews. I had found this upstream ticket mentioning applying a patch to `file` or to downgrade to `5.45` https://github.com/sxyazi/yazi/issues/2536#issuecomment-2755598503. If there's a method to apply the patch for `file` or downgrade to `5.45` without having to rebuild a bunch of its dependencies I can apply it to my private configuration. 

> Won't this just end up included in the next release of file? If so, why patch it right now for nix? Granted, releases don't come often with this package.

I'm hoping to patch it precisely because releases don't come often.

The work arounds I've found for `yazi` so far are inelegant or require me to recompile a bunch of peripheral packages which my PC cannot seem to handle. I was hoping to apply this patch sicne the upstream ticket mentioned arch included this patch, but I can understand the concern of permitting non critical patches and will close this PR if need be.
