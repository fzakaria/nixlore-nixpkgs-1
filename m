From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: re add setEnv to cargo build hooks
Date: Wed, 12 Mar 2025 03:47:22 +0000
Message-ID: <386191.c2716350836@nixpkgs.nixlore.dev>
In-Reply-To: <386191@nixpkgs.nixlore.dev>
References: <386191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386191#issuecomment-2716350836
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right approach.

Generally I think we should not do any changes at the hooks without adding a minimal test under passthru that demonstrates the necessity of the change.

When I recently digged into this, nobody seemed to be really understanding why this setEnv stuff was needed. It seems to be duplicating/overriding some setup logic that should instead be part of the cargoSetupHook and also contains hacky workarounds for some splicing related problem which should be fixed elsewhere instead.

Instead of re-introducing the whole chunk of setEnv, we better only add the minimal amount of code that fixes the problem at hand and demonstrate this with a minimal test, so that people who work on this code later can get an understanding of why this code is there and also have a realistic chance of re-factoring it without having to worry about breaking the world.

Also any setting of variables should probably be done inside cargoSetupHook and nowhere else. The reason it had to be done in every single hook via the setEnv hack was probably because of the splicing issue which was fixed in the mean time

I suggest:
- we revert this change first
- implement a minimal reproducer for the issue  under pkgs/build-support/rust/hooks/test and add it as a passthru test for one of the hooks.
- add minimal lines of code to cargoSetupHook that fix the issue
