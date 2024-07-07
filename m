From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: introduce genJqStructuredSecretsReplacementSnippet, deprecate genJqSecretsReplacementSnippet
Date: Sun, 07 Jul 2024 09:28:46 +0000
Message-ID: <324955.c2212385075@nixpkgs.nixlore.dev>
In-Reply-To: <324955@nixpkgs.nixlore.dev>
References: <324955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324955#issuecomment-2212385075
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though I do not like the idea that users are able to choose between string and JSON secrets, especially with string as the default, I think it is the only backward compatible way.

I believe that string should be a reasonable default.

1. Most of the time, a secret is a string. The old `genJqSecretsReplacementSnippet` already meets the needs of most users.

2. Converting some secrets to JSON string literals is hard since some strong secrets can contain special characters like `"` or `\`.

3. Since typical secrets are string, using plain text files makes the secret files format-orthogonal.

> @linyinfeng Would you like to create a PR?

I created <https://github.com/NixOS/nixpkgs/pull/325217>.
