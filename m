From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "top-level: use callPackages where inheriting packages"
Date: Fri, 19 Jan 2024 02:18:21 +0000
Message-ID: <281932.c1899535150@nixpkgs.nixlore.dev>
In-Reply-To: <281932@nixpkgs.nixlore.dev>
References: <281932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281932#issuecomment-1899535150
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through and checked each of these, and I think most of them should stay. The only ones that should be reverted are:

- citrix-workspace
- netbox
- plik

These 3 use `callPackage` within the file, so those derivations were already overridable, and using `callPackages` to pull them in means that override gets replaced with the wrong one that doesn't include all the arguments they use.

All of the others don't use `callPackage` inside the file for individual packages, instead declaring all dependencies as arguments for that file and building the packages within there. So they should keep using `callPackages`.

I'll open another PR that just reverts those.
