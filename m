From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/languages-frameworks/python: Reword section to make commit rules a bit clearer
Date: Wed, 04 Sep 2024 23:45:45 +0000
Message-ID: <339643.rc1744626459@nixpkgs.nixlore.dev>
In-Reply-To: <339643.patch.00a43d7d03a4@nixpkgs.nixlore.dev>
References: <339643@nixpkgs.nixlore.dev> <339643.patch.00a43d7d03a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339643#discussion_r1744626459
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2017,10 +2017,12 @@ The following rules are desired to be respected:
> [...]
> -  It is highly recommended to specify the current default version to enable
> -  automatic build by ofborg.
> +* Commit names of Python libraries must reflect that they are Python
> +  libraries (e.g. `python311Packages.numpy: 1.11 -> 1.12`).
> +* The current default version of python should be included
> +  in commit messages to enable automatic builds by ofborg.
> +  For example `python311Packages.numpy: 1.11 -> 1.12` should be used rather
> +  than `python3Packages.numpy: 1.11 -> 1.12`.

IIRC, this is out of date ~~and ofborg will build both package sets if you use `python3Packages`~~ (not sure if this was ever true). Therefore this advice is actually counterproductive.

Disclaimer: I have not verified this recently.
