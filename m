From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.chromadb @ 0.5.5 breaks under pydantic >= 1.9 w/ `InvalidSchema` error
Date: Wed, 18 Sep 2024 16:23:11 +0000
Message-ID: <342836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342836
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
From https://github.com/NixOS/nixpkgs/pull/341921#issuecomment-2352983680 when running `open-webui`:
```sh
open-webui[2240831]: SchemaError: Invalid Schema:
open-webui[2240831]: model.config.extra_fields_behavior
open-webui[2240831]:   Input should be 'allow', 'forbid' or 'ignore' [type=literal_error,
open-webui[2240831]: input_value=<Extra.forbid: 'forbid'>, input_type=Extra]
open-webui[2240831]:     For further information visit
open-webui[2240831]: https://errors.pydantic.dev/2.8/v/literal_error
```
### Additional context

@bachp traced this to an interaction between `chromadb` and `langchain-chroma` and pointed to https://github.com/chroma-core/chroma/issues/2687

There are patches to fix this specific issue in chroma and they haven't cut a new release yet.

Patches:
- https://github.com/chroma-core/chroma/pull/2229
- https://github.com/chroma-core/chroma/pull/2577

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342836
