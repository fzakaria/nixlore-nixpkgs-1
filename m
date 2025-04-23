From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: 0.9.34 -> 0.9.36
Date: Wed, 23 Apr 2025 02:00:16 +0000
Message-ID: <399667.c2822872241@nixpkgs.nixlore.dev>
In-Reply-To: <399667@nixpkgs.nixlore.dev>
References: <399667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399667#issuecomment-2822872241
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for a Python library that builds against multiple Python versions, I should use the latest version in my commit message?

According to the [documentation](https://github.com/NixOS/nixpkgs/blob/9c2532dbbc7a0708d935490f69b693d9c984b7e1/doc/languages-frameworks/python.section.md?plain=1#L2), Nixpkgs provides multiple Python package sets, including `python27Packages`, `python3[10–14]Packages`, and `python3Packages`, which currently aliases to `python312Packages`.

In general, we aim to support multiple Python versions, so `python3Packages` should be used as the default reference. If a specific Python version is not supported upstream, you can disable it using the `disabled` option, as shown here:

https://github.com/NixOS/nixpkgs/blob/2dd09f1837dfadab21ff98941444fc351ebe204b/pkgs/development/python-modules/aider-chat/default.nix#L134
