From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: replace jdk23 with jdk24
Date: Thu, 27 Mar 2025 01:50:38 +0000
Message-ID: <391811.c2756244880@nixpkgs.nixlore.dev>
In-Reply-To: <391811@nixpkgs.nixlore.dev>
References: <391811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391811#issuecomment-2756244880
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some context, I am working on a project that absolutely requires JDK 22 features (FFM aka "Panama") and likes to have `jextract` on JDK 23 available in a developer shell (I won't get into the version dependencies of `jextract` in detail here.)  It is tracking `unstable` NixPkgs and I do intend to upgrade to JDK 24 and then 25 as quickly as dependencies allow. I am hoping that eventually the project and a few of its dependencies can be in `Nixpkgs` itself.

I think my concerns apply to most developers working on recent JDKs and riding the bleeding edge. I don't expect support on these JDKs in stable Nix releases (until JDK 25, of course.)

> TBH, I think it's kind of what a project signs up for by relying on a non-LTS Java version.

A project using a non-LTS version signs up for that version no longer being maintained after the next version releases, but not it being deleted. Most other mechanisms for installing/managing JDKs leave the old versions accessible for some period of time. The "functional" nature of Nix and Nixpkgs aggravates this problem. With "imperative" install tools, once installed a package remains, but if I declare I am using particular JDK and Gradle versions in my nix configuration and they are removed it breaks my package.
 
(@emilazy points out that a flake can reference current and old versions of NIxpkgs, but this won't work for packages in Nixpkgs itself)

I guess what I'm asking for is for the most recent **two** JDKs to be maintained in `unstable` with no non-LTS JDKs maintained in stable releases. Deleting 23 in the same PR that adds 24 doesn't allow for this. But I realize the Nix Java team is understaffed so maybe I am being unrealistic. This will be my last comment about this issue on this PR, but I will continue to politely advocate for this elsewhere and as I learn more, I may be able to help with some updates to JDKs.
