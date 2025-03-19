From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Wed, 19 Mar 2025 00:11:37 +0000
Message-ID: <386176.c2734993538@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2734993538
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👋 I'm looking into making things easier here. With 0.48 we plan to publish the .deb files as well.

@tmm1 Thank you! Honestly, if you're publishing the Linux AppImage file (non-deb) and MacOS .dmg files that's good enough. If you switch to the deb format, we'd need to make some changes on this side.

More concerningly, I'm unsure what the automatic download path should be going forward. If the update API is the answer, that's great -- but I have a few questions:
1. Is there a known set of platform keys for x86-linux, arm64-linux, and MacOS{x86,arm64}? I'd rather know than guess and get it wrong. 
2. Can I get a list of all file options for a given platform (or specify the file type in the API query so I can get, for example, plain .AppImage rather than .deb.AppImage with a different layout)?
3. Can I differentiate between the "rolling" release and the previous more stable release? Ideally, a call to the API to get the update url and version would let me specify "rolling" or not. (Similar to how windsurf has a windsurf-next channel for their rolling release)

My concern is when the nix automatic update runs, what will we get? Do we get the bleeding-edge, possibly broken release or a passably stable one? 

If I can ask for rolling vs. stable, we could even make them both available here under different package names (code-cursor vs. code-cursor-next) 

My current plan of attack is:
1. Store the build ID of the current release in the derivation.
2. Call the update api with that build ID.
3. Parse out the new build ID and reconstruct the four download URLs we need {Linux,MacOS}{x86_64,arm64}

Alternately, I'm fine with calling the API four times to get each of the platform-specific builds.

P.S. I'm happy to do the heavy lifting on revising the update script. If you're willing, I'd love to have you as a package maintainer.
