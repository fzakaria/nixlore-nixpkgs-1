From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-pages: move to by-name, fix build
Date: Mon, 24 Feb 2025 15:48:22 +0000
Message-ID: <384774.c2678879758@nixpkgs.nixlore.dev>
In-Reply-To: <384774@nixpkgs.nixlore.dev>
References: <384774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384774#issuecomment-2678879758
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generators must be generated (themselves) using `npm run build:generator`.

This script is performing more side-effects.

```
elm-codegen install && (cd codegen && lamdera make Generate.elm --output elm-pages-codegen.js && mv elm-pages-codegen.js elm-pages-codegen.cjs)
```

Also as you can see it depends on lamdera which is unfree package which will make elm-pages also unfree.

This means there is still a lot that would need to be done to make this feasible as nix package which might make the whole ordeal not worth the time. Personally I don't even use this so it's hard to find a motivation to continue into the rabbit hole to be honest:P
