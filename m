From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Sun, 03 Mar 2024 21:14:59 +0000
Message-ID: <293034.c1975328103@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#issuecomment-1975328103
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the replacement process too format-dependent?

It's mostly `json2X` where X is the format in the derivation.
So rather than `jsonToX cfg.settings` it's effectively `jq -f replace-secrets.jq | jsonToX`. Sure, it needs to output a script rather than a derivation with the final config, but that should be doable I think.

> It saves users/module authors from calling the placeholder per file, and it would have to defer the chosen mechanism to a different option.

But isn't it usually the very same person that needs to make sure that the secret is actually provided? As in, when I set `lib.stringFromSystemdCredential`, I'm also responsible for making sure that there's an actual credential to be loaded (at the very least that means i have to declare `SetCredential=alias:value`).
