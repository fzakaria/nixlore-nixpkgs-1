From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS `apply` script [refactor + feature]
Date: Wed, 08 Nov 2023 16:48:20 +0000
Message-ID: <266290.c1802277105@nixpkgs.nixlore.dev>
In-Reply-To: <266290@nixpkgs.nixlore.dev>
References: <266290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266290#issuecomment-1802277105
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the value in keeping `apply` separate from `switch-to-configuration`? In other words, what if you wrap the existing `switch-to-configuration` with the logic you've outlined here for `apply`?

It would break usages that depend on the existing behavior where `switch-to-configuration` does _not_ update the profile as documented. But it would make the script work as already documented! We can update the manual, but there are many unofficial resources that reference `switch-to-configuration`, so maintaining consistency with it could be helpful.
