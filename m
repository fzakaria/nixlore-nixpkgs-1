From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: try using XDG_RUNTIME_DIR if available
Date: Mon, 09 Jun 2025 09:03:48 +0000
Message-ID: <414231.c2955149939@nixpkgs.nixlore.dev>
In-Reply-To: <414231@nixpkgs.nixlore.dev>
References: <414231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414231#issuecomment-2955149939
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Counter-point for the approach to store it in the cwd:

```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file '/home/ma27/Projects/nixpkgs/.nixos-test-driver/vm-state-mailserver/monitor' has an unsupported type
```

Just encountered this because I didn't remove the `.nixos-test-driver` dir. I assume this happens when an evaluation tries to add the entire `nixpkgs` checkout to the store?

Side-note: while this wouldn't happen with flakes because untracked & ignored stuff isn't added to the store-path, flakes are simply unusable for nixpkgs inm particular and I don't want to have stuff in nixpkgs that doesn't work reasonably without it.

EDIT: to be clear, I'll await feedback from you @tfc before doing another round. Perhaps I'm also holding something wrong in the end ;)
