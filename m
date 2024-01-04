From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Thu, 04 Jan 2024 06:17:22 +0000
Message-ID: <272895.r1803531008@nixpkgs.nixlore.dev>
In-Reply-To: <272895@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#pullrequestreview-1803531008
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> > * Since [upstream](https://github.com/freifunkMUC/wg-access-server/blob/0bfe69e43cdda5f6082792e1cb48cdb223bfaa78/Dockerfile#L28) is generating buildinfo, we should proably generate it  too.
> 
> I've no idea how to do this. 😅

No problem, you can add something like

```nix
preBuild = ''
  VERSION=v${version} go generate buildinfo/buildinfo.go
'';
```
