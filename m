From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.textual: skip failing tests on darwin
Date: Fri, 14 Feb 2025 10:58:14 +0000
Message-ID: <381825.c2658985361@nixpkgs.nixlore.dev>
In-Reply-To: <381825@nixpkgs.nixlore.dev>
References: <381825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381825#issuecomment-2658985361
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Yesterday I didn't pay attention that you made it darwin only, is there a specific reason?

These tests are also flaky on linux, this time I tried to build it and failed, second time it worked, then I can reproduce the failure with `--rebuild`. It's also red on hydra:

![2025-02-14_11-56](https://github.com/user-attachments/assets/ef0edf8f-3411-4dca-91d4-c7c396a2dd87)

I suspect the tests passing has to do with CPU load, as running only the failing tests will make them pass pretty much every time.
