From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: fix filesystem corruption issues
Date: Tue, 17 Oct 2023 18:31:43 +0000
Message-ID: <261661.c1766952031@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661#issuecomment-1766952031
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# current nixos-unstable-small
$ git checkout 982b24c40e743793c966b47b3bb3699881489ae0
$ nix build -f . nixosTests.gitlab
=> https://termbin.com/8y0ka # Structure needs cleaning

# erofs-utils: fix filesystem corruption issues (This PR)
$ git checkout 8b157ab1b572ab907644322a2590906da7d5ff21
$ nix build -f . nixosTests.gitlab
=> https://termbin.com/vylj # Timed out waiting for device /dev/disk/by-label/nix-store

# revert to erofs-utils 1.6
$ git checkout 982b24c40e743793c966b47b3bb3699881489ae0
$ git revert --no-g --no-e 943da8b1a78bc1701666d9c6b34e555af4ac04b1
=> https://termbin.com/vki2 # works fine
```
The erofs image generated with erofs-utils from this PR is broken in a different way than the one from master, but it is still broken, while the image generated with erofs-utils 1.6 works.
