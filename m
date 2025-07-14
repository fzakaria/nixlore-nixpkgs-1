From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: only eliminate directory prefixes when merging BindPaths
Date: Mon, 14 Jul 2025 00:17:20 +0000
Message-ID: <422229.c3067423208@nixpkgs.nixlore.dev>
In-Reply-To: <422229@nixpkgs.nixlore.dev>
References: <422229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422229#issuecomment-3067423208
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would the paths ever have a trailing slash? Example:

```
[
  "/some/dir/"
  "/some/dir/somefile"
]
```

This would currently check `hasPrefix "/some/dir/" "/some/dir/somefile"` (true) but would now check `hasPrefix "/some/dir//" "/some/dir/somefile"` (false).
