From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 14:52:33 +0000
Message-ID: <331491.c2263276872@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2263276872
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're using `finalAttrs`, you'll have to precede every variable name that was defined inside the derivation with that. So:

- ${version} -> ${version} (stays version because we defined it in the `let in` block
- ${pname} -> ${finalAttrs.pname}
- ${meta.description} -> ${finalAttrs.meta.description}
- ...
