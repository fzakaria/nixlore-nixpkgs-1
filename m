From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Mon, 24 Jun 2024 09:44:32 +0000
Message-ID: <299309.r2135224651@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#pullrequestreview-2135224651
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Found more problems during testing: `error occurred performing deprecation mapping for keys 'server.host', 'server.port', and 'server.path' to new key server.address: the new key already exists with value 'unix:///run/authelia/http' but the deprecated keys and the new key can't both be configured`

- According to the error message, the `address` option not just supersedes `host` and `port`, but also the `path` option.

- ~I am using the the `path` configuration option. Right now, I'm not sure how to combine that into the `address` option, together with a unix socket path. This is not a problem to necessarily be solved as part of this PR - I will ask about it upstream -~ but it is an example for why it's preferrable to not put additional restrictions on what's accepted upstream. **EDIT**: found out, you can pass a `?path=...` argument to the unix socket address.

~Second Error: `identity_providers: oidc: option `jwks` must not be configured at the same time as 'issuer_private_key' or 'issuer_certificate_chain'`~ **EDIT**: solved it. I could update my cert chain config. Will contribute this.

- This one looks, like it should be fixed in my config. I'll check on how to do that.
