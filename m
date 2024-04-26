From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alacritty-theme`: `passthru.updateScript` is incorrect
Date: Fri, 26 Apr 2024 10:53:05 +0000
Message-ID: <306718.c2079154361@nixpkgs.nixlore.dev>
In-Reply-To: <306718@nixpkgs.nixlore.dev>
References: <306718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306718#issuecomment-2079154361
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon delving into the source code of `nix-update`, it appears that it adheres to versioning guidelines:

> - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
>
>   Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.

Given the presence of an existing tag, `nix-update` recognizes it as the latest released version and follows this convention. This behavior is evident in the source code of `nix-update`:
https://github.com/Mic92/nix-update/blob/cafad8ced8a59fd8ab5607fbdd29bf4043a73e74/nix_update/version/github.py#L51-L62

Regrettably, I am uncertain if there exists a straightforward method to prompt `nix-update` to disregard the tags and behave as if there were no prior releases.
