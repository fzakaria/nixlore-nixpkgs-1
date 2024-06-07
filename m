From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djview: 4.10.6 -> 4.12
Date: Fri, 07 Jun 2024 23:47:30 +0000
Message-ID: <267944.c2155701702@nixpkgs.nixlore.dev>
In-Reply-To: <267944@nixpkgs.nixlore.dev>
References: <267944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267944#issuecomment-2155701702
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when merged with master:
```
error:
       … while calling the 'listToAttrs' builtin

         at /nix/store/0anpglz0hkcvl5plw9wy628pcjn786p7-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:1:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             | ^
           47|

       … while calling the 'concatMap' builtin

         at /nix/store/0anpglz0hkcvl5plw9wy628pcjn786p7-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:14:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             |              ^
           47|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'mainProgram' already defined at /dev/shm/nixpkgs-review/pr-267944/nixpkgs/pkgs/applications/graphics/djview/default.nix:57:5

       at /dev/shm/nixpkgs-review/pr-267944/nixpkgs/pkgs/applications/graphics/djview/default.nix:62:5:

           61|     maintainers = with maintainers; [ Anton-Latukha ];
           62|     mainProgram = "djview";
             |     ^
           63|     longDescription = ''
```

I assume some other PR must've already added mainProgram
