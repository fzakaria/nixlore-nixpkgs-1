From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should `meta.homepage` endswith a trailling `/`?
Date: Thu, 25 Jul 2024 23:06:24 +0000
Message-ID: <330032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330032
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seems like a third of packages have `meta.homepage` that endswith a trailing `/`.

### Steps to reproduce

```bash
$ grep -rP 'homepage = ".*/"' . | wc -l
7882
$ grep -rP 'homepage = ".*[^/]"' . | wc -l
23181
```

In the doc, the given example also endswith a trailing `/`:
https://nixos.org/manual/nixpkgs/stable/#var-meta-homepage

Newest `CONTRIBUTING.md`, also use the trailing `/` in editorconfig url:
> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?plain=1#

Normalizing them either way would be nice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330032
