From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: 4.0.1 -> 4.1.0
Date: Sun, 05 May 2024 17:19:15 +0000
Message-ID: <307100.c2094883485@nixpkgs.nixlore.dev>
In-Reply-To: <307100@nixpkgs.nixlore.dev>
References: <307100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307100#issuecomment-2094883485
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So overall this PR looks like a "breaking change"? Note that the 24.05 schedule doesn't allow to merge such changes currently (in general): [#303285 (comment)](https://github.com/NixOS/nixpkgs/issues/303285#issuecomment-2090324260)

The necessary patch to `tpm-pytss` is included, so this shouldn't break any builds; furthermore, I am currently checking that `tpm-pytss` build properly (which involves rebuilding most of everything anyhow)

I'd consider it a `tpm-pytss` bug (that is exposed by the update) rather than a breaking change in `tpm2-tss`, given that what broke `tpm-pytss` isn't anything like an API or ABI change, but `tpm-pytss` processing some header files with regexps for some reason (I didn't look into why, and I honestly don't *want* to know)
Otherwise, even reformating headers would be a potential breaking change to a library.
