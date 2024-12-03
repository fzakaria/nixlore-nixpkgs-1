From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 20:01:24 +0000
Message-ID: <361450.c2515436607@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2515436607
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So technically we do not need to patchelf the apphosts themselves, but we could instead patch them on the SDKs/runtimes and not need to patch any apphost at all unless if it's a self-contained deployment.
> 
> This sounds fine, but there are things patched here that are self contained, right?

I'm unsure, I think it'd require testing honestly. To me it doesn't make sense to distribute a nuget package that people will use the SDK to install and make it self-contained, but technically there's nothing preventing it from happening in practice.

> 
> > another thing I was considering is why we don't use autoPatchelfHook on the nuget packages instead
> 
> This also sounds good, but would we still need `--add-needed`? I think things are currently patched before +x is set on them. Is that a problem? Does it help solve this problem?

Well, we could still have the `--add-needed` since it'll be required for self-contained binaries, but I think allowing users to provide extra libraries for the nuget patch step to use would be helpful by making the build error out instead of passing by undetected when there are native libraries inside the packages.
