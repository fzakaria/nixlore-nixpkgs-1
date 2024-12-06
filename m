From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.1 -> 2.4.3
Date: Fri, 06 Dec 2024 04:37:35 +0000
Message-ID: <362117.c2522105822@nixpkgs.nixlore.dev>
In-Reply-To: <362117@nixpkgs.nixlore.dev>
References: <362117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362117#issuecomment-2522105822
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perfect timing! I've spent over a day trying to upgrade this package. I kept getting conflicts and hash mismatches. (I did `bundler lock && bundix` in vagrant and vagrant-libvirt source trees, but hit various build issues after that.)
> 
> Can you describe in the commit message exactly what you did?

Sure thing; I'm going to remove `broken` so I'll rebase with an expanded commit message.

Long term I (or somebody) needs to punch out a small script to help generate updates because it.. isn't straightforward. The tl;dr is

- Clone the vagrant repository; check out the desired version tag
- `bundle lock` then `bundix`; overwrite `gemset.nix` 
- When crawling the diff I noted the old gemset doesn't include the `vagrant` gem itself. Unsure if this breaks the build or not but I removed it to stay consistent
- Clone vagrant-libvirt, check out the desired tag
- I _commented out_ the `development` and `test` groups before `bundle lock` because they pulled in problematic dependencies that clashed with `vagrant` and `bundle` doesn't accept a group argument for `lock`. 
- `bundix` and tweak `vagrant-libvirt` in `gemset.nix` to change the source URL from a relative path
- Copy over the vagrant-libvirt `gemset.nix`

Unfortunately this seems like a very brittle process since both upstream projects don't ship their own `Gemfile.lock` files and a `bundle lock`  is inherently time-dependent and there isn't much of a guarantee you'd get the same result a month from now, but at least we have a functional commit at this point in time.
