From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update: Broken GitHub compare link inside commit.
Date: Fri, 28 Mar 2025 21:23:26 +0000
Message-ID: <394072.c2762558885@nixpkgs.nixlore.dev>
In-Reply-To: <394072@nixpkgs.nixlore.dev>
References: <394072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394072#issuecomment-2762558885
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is `adminer` has a `fetchurl` fetcher instead of the more common `fetchFromGitHub`, so there will be no `src.rev` or `src.tag` set which is currently needed to generate the diff. We could try extracting the version from `src.url`, I'm not sure if there's a better solution.

> Some repos show None...(version) and others show (version)...(version) instead of v(version)...v(version)

Can you share which other packages have you experienced this issue with?
