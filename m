From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.apprise
Date: Tue, 08 Oct 2024 02:48:06 +0000
Message-ID: <346894.c2398594361@nixpkgs.nixlore.dev>
In-Reply-To: <346894@nixpkgs.nixlore.dev>
References: <346894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346894#issuecomment-2398594361
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the tests ran in the Nixos environment running threaded/asynchronous instead of sequential?

Looks like this is the cause! We started doing this when upgrading to 1.2.0 [2 years ago](https://github.com/NixOS/nixpkgs/pull/203390) following https://github.com/caronc/apprise/commit/00f6626ba62e68ad89f7e5b9f56b451e9c30d12f -- but I am a bit confused as upstream still [installs](https://github.com/caronc/apprise/blob/4cf74bea44f7c0dd55433bdb2a53c936c1a11748/dev-requirements.txt#L6) `python-xdist` and sets `Parallel = True` in [coveragerc](https://github.com/caronc/apprise/blob/4cf74bea44f7c0dd55433bdb2a53c936c1a11748/.coveragerc#L4)

In any case, I've opened #347214 which re-enables all tests. Many thanks for reaching out here to help us fix this :)
