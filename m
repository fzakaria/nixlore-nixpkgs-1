From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Sat, 06 Jan 2024 13:59:00 +0000
Message-ID: <278925.c1879695673@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-1879695673
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where did the attribute version = "20210924.1620"; come from?

This is the version format [MELPA unstable](https://github.com/melpa/package-build/blob/414b328a4f18a6237867739c56e8777e8086d2e8/package-build.el#L523-L533) uses.

```elisp
(let ((time 1703448134))
  (concat (format-time-string "%Y%m%d." time t)
          (format "%d" (string-to-number
                        (format-time-string "%H%M" time t)))))
```

`time` is produced by a [git command](https://github.com/melpa/package-build/blob/414b328a4f18a6237867739c56e8777e8086d2e8/package-build.el#L339-L349) `git log -n1 --first-parent --pretty='format:%H %cd' --date=unix`.

I think `fileSpecs` has no effect since https://github.com/NixOS/nixpkgs/commit/d3cea4860862754d74f60a4332c24b646f1446c9#diff-2a37290b0927d8abb03148a01a10a84dd3a18be9be80d27c7aac6c02d8ea6841L14
