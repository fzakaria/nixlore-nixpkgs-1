From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Sun, 01 Dec 2024 00:00:11 +0000
Message-ID: <355973.c2509481766@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2509481766
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a line like this could be added?

```nix
assert lib.assertMsg (tag != null -> rev == "refs/tags/${tag}") "fetchFromGitHub: `tag` and `rev` arguments are mutually exclusive"
```

(though this technically does still allow using them together :p)
