From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Fri, 18 Jul 2025 15:35:54 +0000
Message-ID: <425555.c3089878034@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3089878034
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can use specific GPG keys instead. I'll need to know which ones to use. However, my understanding is that with GPG verification as long as one of N keys has signed, it's considered verified. One way to apply a quorum is to:

1. Add one of the required keys to an empty key ring.
2. Perform verification.
3. Clear/delete the key ring.
4. Repeat.

As for `sha256sum`, perhaps a better way is to extract the hash for `bitcoin-${finalAttrs.version}.tar.gz` into a separate file, and then use `sha256sum` against that. Then I wouldn't need to use the `--ignore-missing` flag.
