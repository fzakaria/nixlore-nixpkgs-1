From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: take header and footer on CLI
Date: Sat, 25 Nov 2023 16:00:20 +0000
Message-ID: <269905.c1826363867@nixpkgs.nixlore.dev>
In-Reply-To: <269905@nixpkgs.nixlore.dev>
References: <269905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269905#issuecomment-1826363867
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for some reason mypy type checks have started to fail at some point in completely unrelated places, no clue what that's about :/

I got some type errors due to nested lookups on unimported modules, is this what you're getting as well?

For example:
```python
    def heading_ids(state: markdown_it.rules_core.StateCore) -> None:
```
breaks on `rules_core` not a known member of `markdown_it`, because the `markdown_it` doesn't declare an attribute named `rules_core`, it's a nested module. To solve this I have to `import markdown_it.rules_core` as well.
