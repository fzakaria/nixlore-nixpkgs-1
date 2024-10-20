From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sun, 20 Oct 2024 16:47:30 +0000
Message-ID: <349841.r2380554783@nixpkgs.nixlore.dev>
In-Reply-To: <349841@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#pullrequestreview-2380554783
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be working a lot better with the changes you suggested.

Unfortunately there are still problems:
```shell
$ nix shell nixpkgs#desktop-file-utils -c desktop-file-validate result/share/applications/die.desktop
> error: value "#VERSION#" for key "Version" in group "Desktop Entry" is not a known version
```

It seems `die.desktop` in `$out` differs from `LINUX/die.desktop` in `$src`.
Could you investigate why? Generally we have at least two options here:

- fix copied/modified desktop file
- remove and generate our own again

Also `$out/lib/{bin,share/applications,icons}` should be removed.
