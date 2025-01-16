From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Jan 2025 14:53:36 +0000
Message-ID: <373790.c2595940541@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2595940541
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you remove them. Bubblejail will install Python modules in to the site packages.

D'oh! I had forgotten this detail. This does indeed allow python to find the dependencies.

However, I have a new problem:
![image](https://github.com/user-attachments/assets/945fb325-863e-4c3e-8d8b-cdc58726e516)
T_T

Removing the reference to `PYTHON_SHEBANG_SHORT_OPTS` from the base launch template doesn't have any effect. Although it _does_ trigger an automatic patch post-build that substiutes `/usr/bin/env python3` with the direct path to python3 in the nix store.
