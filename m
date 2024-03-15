From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hare: build framework decision
Date: Fri, 15 Mar 2024 14:51:39 +0000
Message-ID: <296169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296169
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`Hare` is getting big enough on nixpkgs to justify an specific build framework.

As of now, two solutions were proposed:

1. `buildHarePackage` (https://github.com/NixOS/nixpkgs/pull/294881); and
2. a hare hook (https://github.com/NixOS/nixpkgs/pull/295155#issue-2180430070).

See the PRs for the description of what they can achieve and their limitations.

## Proposing new solutions

To propose a new solution, it must achieve the following goals:

1. Do not require the derivation to specify the architecture for cross-compilation (both the `buildHarePacakge` and the `hare hook` set `-a<arch>` on `HAREFLAGS`, be it as an environment variable, be it as a make variable;
2. Must set the `HARECACHE` environment variable to a writable directory.

## Hare package maintainers

@starzation, @uninsane, @patwid and @auchter.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296169
