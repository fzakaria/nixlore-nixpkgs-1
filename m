From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: add bash to allow Shell Extension matches
Date: Mon, 30 Dec 2024 18:26:46 +0000
Message-ID: <304360.c2565792780@nixpkgs.nixlore.dev>
In-Reply-To: <304360@nixpkgs.nixlore.dev>
References: <304360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304360#issuecomment-2565792780
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it may be a week or two before I can test on a linux system; the home-manager module for darwin includes non-nix paths in the launchd config so it works without this change (https://github.com/nix-community/home-manager/blob/10e99c43cdf4a0713b4e81d90691d22c6a58bdf2/modules/services/espanso.nix#L136).

The code changes look fine -- @KenMacD can you confirm that expanding shell snippets fails without this change and succeeds with it?

I had hoped having bash in `buildInputs` would be sufficient for this, but I'm primarily using espanso on darwin so hadn't noticed. Is bash required for anything else? Perhaps it could be dropped from buildInputs?
