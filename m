From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twenty: init at 1.0.4
Date: Mon, 07 Jul 2025 13:31:08 +0000
Message-ID: <423186.c3045161673@nixpkgs.nixlore.dev>
In-Reply-To: <423186@nixpkgs.nixlore.dev>
References: <423186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423186#issuecomment-3045161673
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is caused by a double slash not being sanitized (we just copy the field from the zip file, while yarn parses it as a path and re-encodes it):
```
64c64
< 03E3 Filename Length       0025 (37)
---
> 03E3 Filename Length       0026 (38)
66,67c66,67
< 03E7 Filename              'node_modules/treeverse/lib/breadth.js'
< 040C PAYLOAD
---
> 03E7 Filename              'node_modules/treeverse/lib//breadth.js'
> 040D PAYLOAD
69,154c69,154
