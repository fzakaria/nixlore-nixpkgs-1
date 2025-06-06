From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2168 -> 2233 (2024-05-03 -> 2025-04-28)
Date: Fri, 06 Jun 2025 14:24:29 +0000
Message-ID: <403859.c2949428544@nixpkgs.nixlore.dev>
In-Reply-To: <403859@nixpkgs.nixlore.dev>
References: <403859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403859#issuecomment-2949428544
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears as if you ran into a package that appears to have 3 inactive maintainers (`gn.meta.maintainers`).

@networkException and I (`chromium.meta.maintainers`) only happened to be pinged because of the changes made to the `gn` overrides in `chromium`.

From what I can tell, `gn` is a bit messy in nixpkgs because it is essentially unversioned ("whatever chromium stable uses") and different approaches to version it were tried over the years. This is part of the reason why the package itself has a `generic.nix` abstraction, but only a single version in `package.nix` using that nowadays.

If we encounter issues with some `gn` consumers that can't be patched to work with a newer of `gn` as part of the next staging cycle, we can always opt to reintroduce this previous version as `gn2168` or whatever[^1][^2].

Can you please update this PR to the latest `rev` from https://github.com/NixOS/nixpkgs/blob/a5df9ceb5f057fdbe6f7e7a2a0350c878e34da25/pkgs/applications/networking/browsers/chromium/info.json#L14-L17

I will merge this shortly after.

Thanks :)

[^1]: https://github.com/NixOS/nixpkgs/pull/138359/commits/786b4216c5481d8826c42defabed4721a74e1cd0
[^2]: #353310
