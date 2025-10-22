From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 13:52:04 +0000
Message-ID: <271762.rc2452182846@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.3a4c37457b69@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.3a4c37457b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2452182846
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

As the recommended way to override `stdenv` is changing, that should be mentioned in the release notes.

```md
- Passing `stdenv` to `buildPythonPackage` or `buildPythonApplication` has been deprecated and will trigger an error in a future release.
  Instead, you should _override_ the python build helper, e.g. `(buildPythonPackage.override { stdenv = customStdenv; })`.
```

If this will be backported, I guess that should be the 25.05 release notes? Although, it feels strange to add a 25.05 release note this late into 25.11...
