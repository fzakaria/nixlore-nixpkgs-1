From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: init at 0.11
Date: Mon, 13 Jan 2025 16:54:21 +0000
Message-ID: <373495.r2547236396@nixpkgs.nixlore.dev>
In-Reply-To: <373495@nixpkgs.nixlore.dev>
References: <373495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373495#pullrequestreview-2547236396
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested like this:
```
› nix-shell -E 'with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/pull/373495/head.tar.gz") {}; mkShell { buildInputs = [ (python3.withPackages (ps: [ ps.llm ps.llm-anthropic ])) ]; }'
› llm keys set anthropic --value "$(llm keys get claude)"
› llm prompt --model claude-3.5-sonnet "give me some random text as a test"
Here's some random text:

The purple elephant danced through fields of neon mushrooms while reciting Shakespeare backwards. Meanwhile, three clockwork penguins wearing top hats debated the merits of underwater basket weaving. A passing cloud shaped like a teapot sprinkled cinnamon rain onto a chorus of singing cacti. 

The mechanical giraffe's quantum physics lecture was interrupted by a breakdancing squad of mathematical equations. In the distance, a library of forgotten dreams collected dust on shelves made from crystallized laughter. As the sun set, it turned into a disco ball, casting rainbow reflections across the surface of a lake filled with floating origami boats.

That should work as some suitably random test text!
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373495`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist

Reviewed-by: ShaddyDC <ShaddyDC@users.noreply.github.com>
