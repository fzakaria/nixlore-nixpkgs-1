From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 18:51:04 +0000
Message-ID: <307833.c2086572686@nixpkgs.nixlore.dev>
In-Reply-To: <307833@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#issuecomment-2086572686
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador out of a whim / "twinge of madness" I started work to add darwin-sdk-14. Is that something you might be interested in pursuing further together and to possibly propose it to #229210?

I just scrolled through the PR.. "twinge of madness" doesn't sound like an overstatement 😆 

I'm not too sure which SDK is the best one for blender on x86_64-darwin. I don't have access to one (only aarch64-darwin) and I'm not sure how much rosetta interferes with the build process and the libraries used in the process. It could well be, that the last intel based SDK (see https://developer.apple.com/support/xcode/) 11.1 could fix the build issues for x86_64-darwin. 
The new ones mainly concern the aarch64-darwin architecture (I think) and blender builds well with the current old ones on aarch64-darwin (except the missing metal render support).

If you continue working on the PR, give me a ping and I'll try to test some of the changes.

If I have time (some time next week maybe) I try to use my branch here with the PR and see if another sdk works better for x86_64-darwin

EDIT: 
The warning I get for aarch64-darwin for metal is:
```
Metal version too old, must be SDK 12.0 or newer
Metal not found, disabling WITH_CYCLES_DEVICE_METAL
```
So, yes, an update of the sdk would benefit both packages 👍
