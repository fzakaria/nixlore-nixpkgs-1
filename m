From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Tue, 11 Mar 2025 16:02:31 +0000
Message-ID: <364362.c2714895014@nixpkgs.nixlore.dev>
In-Reply-To: <364362@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#issuecomment-2714895014
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The eigen update broke eigenrand (tested a revert locally):

> The eigen update also broke kstars it seems (https://github.com/NixOS/nixpkgs/pull/386939)

> Yeah, this broke at least three other builds

Let's add them to `eigen.passthru.tests`! Also I see that the two reverts are doing `overrideAttrs` and `fetchPatch` in-place: IMO we should instead keep the `eigen` definition more generic, introduce something like `eigenVersions`, and keep public attributes for all versions that are are used as dependencies. I can do this some time in the coming weeks if no one else gets around to
