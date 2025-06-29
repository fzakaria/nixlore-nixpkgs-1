From: "HU90m" <HU90m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sun, 29 Jun 2025 05:22:34 +0000
Message-ID: <406228.c3016320407@nixpkgs.nixlore.dev>
In-Reply-To: <406228@nixpkgs.nixlore.dev>
References: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3016320407
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I believe you're right. The package field was just me being explicit. It doesn't do anything in this case because we don't want to use a different name for the crate.

Sorry, I didn't realize specifying a tag would change how the create was vendored. Is there a reason we can't have this work without a tag field. If people are using a Cargo git dependency, it's not uncommon that they'd want to track the head of the crate to get unreleased features, in which case the upstream crate is less likely to have a tag for the commit they want to use.


I've put a commit on the branch that adds a tag. I gets past the workspace link issue, but It still fails to build due to what appears to be a vendored path issue:

```
   Compiling avian2d v0.2.0 (https://github.com/Jondolf/avian.git?tag=v0.2.0#5b809012)
error: couldn't read `/build/cargo-vendor-dir/avian2d-0.2.0/../../src/lib.rs`: No such file or directory (os error 2)

error: could not compile `avian2d` (lib) due to 1 previous error
```
