From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 17:08:27 +0000
Message-ID: <383115.rc1974008837@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458268@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1974008837
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
> @@ -1,10 +0,0 @@
> -gradle.projectsLoaded {

> I thought this is what people would expect when using unstable

This PR won't just affect unstable though since `nixDownloadDeps` was included in 24.11, and there should be a clear migration path for the next release.

It would be ok to make this change without a deprecation stub if `nixDownloadDeps` didn't already exist in a stable release.

> What is the timeline for completely removing it after this PR is merged?

24.11 will reach EOL once 25.05 is released, so it would be ok fully remove it after 25.05 is out.

> Should the nixDownloadDeps task also come with a deprecation notice? How about an entry in the [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md)?

Oh yep good point - an entry should also be added to the release notes indicating the breaking change.
