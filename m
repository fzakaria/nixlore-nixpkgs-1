From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Thu, 26 Sep 2024 04:22:23 +0000
Message-ID: <344544.c2375841245@nixpkgs.nixlore.dev>
In-Reply-To: <344544@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#issuecomment-2375841245
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thank your for your feedback.

I have integrated Corretto because it is used in my organization. Several other people [had](https://github.com/NixOS/nixpkgs/issues/244456) [requested](https://github.com/NixOS/nixpkgs/issues/114795) it in the past. Several people have expressed the need for corretto on Darwin which currently doesn't exist. Here is a non-working/draft [PR](https://github.com/NixOS/nixpkgs/pull/290808) for some context.

In my case, the build infrastructure locks down the used Java version (via gradle, `vendor = JvmVendorSpec.AMAZON`) so I could not build anything (on NixOS) without removing that condition (and using OpenJDK).

One thing I'd like to explore in the future is separate the corretto build from the OpenJDK builds. Currently, `mk-corretio.nix` overridesAttributes on the corresponding JDK build. I think (now) that this is needlessly binding the two projects.
