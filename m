From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: fix build & misc cleanups
Date: Thu, 16 Nov 2023 15:14:41 +0000
Message-ID: <263916.c1814652614@nixpkgs.nixlore.dev>
In-Reply-To: <263916@nixpkgs.nixlore.dev>
References: <263916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263916#issuecomment-1814652614
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is odd, it builds successfully on my M1 when run manually in a `nix develop` shell.
When run via `nix build`, it hangs on in the `mysql2sqlite` script (both with and without sandboxing enabled). Trace output:
```
+ Op_push_re
+ Op_push_i
+ Op_push_i
+ Op_field_spec_lhs
+ Op_sub_builtin
+ Op_field_assign
+ Op_pop
+ Op_push_re
+ Op_push_i
+ Op_push_i
+ Op_field_spec_lhs
+ Op_sub_builtin
```

I say hang in a loose sense - it eventually progresses to another `Op_sub_builtin`, and I'd image it'd finish eventually.
