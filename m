From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: move web to arguments
Date: Sun, 09 Feb 2025 11:42:01 +0000
Message-ID: <380576.c2646190996@nixpkgs.nixlore.dev>
In-Reply-To: <380576@nixpkgs.nixlore.dev>
References: <380576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380576#issuecomment-2646190996
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR!

I just tried a few things to make the overriding easier than what you proposed, but it either did not work or had other problems.
The most promising one was to move `web` as a custom attribute of `buildGoModule`:
- Pros: Allow overriding the default value of `web` (with `pkgs.authelia.overrideAttrs(old: { web = old.web.overrideAttrs(...); })`)
- Cons: As per [the overriding documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/using/overrides.chapter.md?plain=1#L120), the reference to `web` in `postPatch` will not point to the overriden package, so one would need to also override `postPatch`

So, even though your solution does not allow using the default value, I think it would be preferred compared to requiring one to override all usages of `web`.

The only change I would do is renaming `web` to something like `authelia-web`:
Because, if I understand correctly, as nixpkgs packages are passed as arguments if their name match, I fear that if one day a `web` package is created, it may break this one as the default argument would then not be used but the new package.
While, by having a `authelia-web` argument, we would be pretty sure this would never happen.
