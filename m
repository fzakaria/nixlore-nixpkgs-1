From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Direnv support
Date: Wed, 26 Jun 2024 14:25:10 +0000
Message-ID: <322650.c2191849448@nixpkgs.nixlore.dev>
In-Reply-To: <322650@nixpkgs.nixlore.dev>
References: <322650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650#issuecomment-2191849448
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Originally posted by @Frontear in https://github.com/NixOS/nixpkgs/issues/322512#issuecomment-2190423354_:

Not a fan of a `.envrc` being added by default. My reason is fairly simple, I like to put my `GITHUB_TOKEN` for `nixpkgs-review --post-result`, and I have a global ignore to prevent my `nixpkgs` fork from seeing it, so that whenever I `git add -A` any changes, they ignore the .envrc.

Having it default included means its tracked, which means per-user secrets have a chance to end up accidentally in a commit. Sure this is a user error and isn't necessarily nixpkgs responsibility, but I honestly think I'd prefer it being left out and left to the user to create and maintain.

---

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/issues/322512#issuecomment-2190519880_:

@Frontear It's very standard to commit the `.envrc` file, I don't think it's worth everybody having to add it manually for such edge cases. Here are some workarounds you can use:
- Unset `GITHUB_TOKEN` and install the GitHub CLI (`pkgs.github-cli`) instead, which [nixpkgs-review can use](https://github.com/Mic92/nixpkgs-review/blob/b85f5b097bf23480c0d532269aaa50154ed88b06/nixpkgs_review/cli/__init__.py#L147-L150) to get the token
- Set the token in `~/.config/direnv/direnvrc` instead, which gets loaded before `.envrc`
- Use `git update-index --assume-unchanged .envrc` for Git to never try adding it

---

_Originally posted by @Frontear in https://github.com/NixOS/nixpkgs/issues/322512#issuecomment-2190525500_:

I've always believed envrc shouldnt be commited due to it holding environment secrets, unless im conflating the role of .env with .envrc. In any case thats fair that everyone needing to manually make one is tedious.

---

_Originally posted by @peterhoeg in https://github.com/NixOS/nixpkgs/issues/322512#issuecomment-2191447181_:

I'm using this pattern all over in `.envrc`:

```sh
for f in .env .env.local .env.secrets; do
  dotenv_if_exists $f
done
```

And those files are then obviously gitignored.
