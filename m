From: "aRustyDev" <aRustyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password (CLI) getting permissions error from inside of pre-commit
Date: Mon, 22 Jul 2024 01:23:54 +0000
Message-ID: <327439.c2241875557@nixpkgs.nixlore.dev>
In-Reply-To: <327439@nixpkgs.nixlore.dev>
References: <327439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327439#issuecomment-2241875557
X-GitHub-Login: aRustyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I'm still not clear on the "Why" here, but I do have a fix/workaround

It seems that NixOS stores the op bin in a weird way that changes the permissions on it? (still not entirely clear on this part)

But my solution ended up being to do the following in my .pre-commit-config.yaml
```yaml
  - repo: https://github.com/gitguardian/ggshield
    rev: v1.29.0
    hooks:
      - id: ggshield
        language_version: python3
        stages: [commit]
        entry: bash -c 'op run --env-file="./op.env" -- ggshield secret scan pre-commit'
```
It might also have been that when pre-commit runs it tries to start a shell from python, so that might have funked up the permissions? Either way, spinning up the new shell fixed my errors.
