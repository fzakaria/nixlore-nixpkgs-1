From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diagrams: 0.24.2 -> 0.24.4
Date: Sat, 15 Mar 2025 00:26:01 +0000
Message-ID: <389887.c2726055105@nixpkgs.nixlore.dev>
In-Reply-To: <389887@nixpkgs.nixlore.dev>
References: <389887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389887#issuecomment-2726055105
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not working. I tested it locally, and it seems(???) poetry [may have changed](https://python-poetry.org/docs/pyproject/#exclude-and-include) how it handles `include`


> If no format is specified, include defaults to only sdist.

This patch seems to sort it:

```
-include = ["resources/**/*"]
+include = [{ path = "resources/**/*", format = ["sdist", "wheel"] }]
```
