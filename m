From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Mon, 27 Jan 2025 16:07:09 +0000
Message-ID: <374944.r2575866936@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#pullrequestreview-2575866936
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Update script works
  - changes to the script seem fine
    - (I'm assuming that `trurl` thing is for properly encoding spaces in the darwin url)
- Didn't see changes in the linux derivation logic itself.
- I don't know if `open -na` is the proper way of doing wrapping on darwin or if `makeWrapper` is better, but if this works fine, I won't complain.
- The filenames of the fetched artifacts are very weird, so it might be helpful if they were renamed to something more friendly with `name = "..."`, however since that would complicate the update script, I don't think it's necessary.
- Since there's two layers of `callPackage` (the automatic `by-name` one and the one in `package.nix`) only the outer one ca be used to override the package.
  - this means you can't really override the package properly, though this isn't *that* important

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
