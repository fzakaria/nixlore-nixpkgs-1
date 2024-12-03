From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 19:20:40 +0000
Message-ID: <361450.c2515393053@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2515393053
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So technically we do not need to patchelf the apphosts themselves, but we could instead patch them on the SDKs/runtimes and not need to patch any apphost at all unless if it's a self-contained deployment.

This sounds fine, but there are things patched here that are self contained, right?

> another thing I was considering is why we don't use autoPatchelfHook on the nuget packages instead

This also sounds good, but would we still need `--add-needed`?  I think things are currently patched before +x is set on them.  Is that a problem?  Does it help solve this problem?

There are a couple of issues related to this:

https://github.com/NixOS/nixpkgs/issues/91946
https://github.com/NixOS/patchelf/issues/373

But neither seems to have a solution.
