From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.overrideSDK: propagate SDK override to bintools.
Date: Thu, 21 Dec 2023 00:30:53 +0000
Message-ID: <265139.c1865314188@nixpkgs.nixlore.dev>
In-Reply-To: <265139@nixpkgs.nixlore.dev>
References: <265139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265139#issuecomment-1865314188
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this while working on https://github.com/NixOS/nixpkgs/issues/236414. The problem I’m encountering is D3DMetal checks the OS version at runtime and fails even though I’m running macOS 14.2, which is above the minimum required (14.0). The problem appears to be due to the way SDK version and deployment target are handled by clang.

What’s happening is clang passes the SDK version unconditionally to the linker. It infers it from the deployment target or the SDK if `SDKROOT` or `-isysroot` are specified. As far as I can tell, there is no way to tell clang to use a particular SDK version and a separate deployment target except by providing an actual SDK.

I was able to build Wine using the stub SDK from xcodebuild. I am able to launch FFXIV using D3DMetal instead of DXVK, so the SDK root doesn’t have to be a complete one.

The fix would be to provide the stub SDK in the stdenv with a flag (e.g., `NIX_NO_DEFAULT_SDKROOT`) for things that need a fully functional SDK root. The contents of the SDK root would be based on the stdenv. xcodebuild would then use this SDK root instead of its own one. It fear breakage though. @toonn Any thoughts?
