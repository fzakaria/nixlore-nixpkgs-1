From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Fri, 21 Feb 2025 16:23:45 +0000
Message-ID: <365111.c2674996025@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#issuecomment-2674996025
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to be [the only thing blocking this](https://github.com/NixOS/nixpkgs/pull/365111#pullrequestreview-2585633814), right @MattSturgeon?

Based on @natsukium's feedback in #381975, I wasn't sure if additional changes would be required. Looking through the diff it seems the other packages are _mostly_ already compliant, however they should also:

- Have a check phase (usually this means adding `pytestCheckHook` to `nativeCheckInputs`)
- Also check their modules can be imported (`pythonImportsCheck`)

See https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages

> I could start a PR with my local branch of your PR [...] if you don't mind me taking over.

Sounds good to me, I'm sure @poperigby and @ByteSudoer would be fine with that. Usual practice for continuing a dormant PR would be to just open a new PR and cc the relevant people.

Also a good idea to tag the new PR as ["closing"](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/using-keywords-in-issues-and-pull-requests) this one, #324293, and any relevant package request issues. That way they get automatically closed when the PR is merged.

If @poperigby and @ByteSudoer are being kept as maintainers, you'd definitely want their ACK on the new PR to agree to that.

Ideally, as the PR author you'd also add yourself as a maintainer on the new packages. Maybe you'd consider adding yourself as a pyzstd maintainer too?
