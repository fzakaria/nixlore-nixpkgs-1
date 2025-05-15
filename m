From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.19.7 -> 1.19.8, adopt orphan, CVE-2025-29482
Date: Thu, 15 May 2025 07:55:55 +0000
Message-ID: <405259.c2882913441@nixpkgs.nixlore.dev>
In-Reply-To: <405259@nixpkgs.nixlore.dev>
References: <405259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405259#issuecomment-2882913441
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But i'm not sure what to do about `CVE-2025-29482`

For unstable and 25.5 its quite simple, we just merge this pr.

For stable (24.11) it gets a bit more complicated.
due to #405972 all other versions of libheif seem to be vulnerable, we will need to backport this to stable (24.11) or 
if the backport breaks something, i will need to cherrypick the vuln fixes for 1.18.2
