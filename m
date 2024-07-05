From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Fri, 05 Jul 2024 19:11:49 +0000
Message-ID: <324665.c2211307438@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2211307438
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the problem is that we expect the Unicode associative array value be preserved as something like `"世界"`, but it turns out to be `$'\344\270\226\347\225\214'`.
> 
> `$'\344\270\226\347\225\214'` is just the UTF-8-encoded `"世界"` [in octal](https://www.gnu.org/software/bash/manual/html_node/ANSI_002dC-Quoting.html). Guess what,
> 
> ```
> $ echo $'\344\270\226\347\225\214'
> 世界
> ```

Alright, but these tests pass on the source repo CI, so it has to be something in our environment that we're missing.

I was able to verify that the `1.15.0` already contains the change that breaks our execution of the same tests.
