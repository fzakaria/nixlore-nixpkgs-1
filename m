From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Tue, 13 Aug 2024 22:22:26 +0000
Message-ID: <332612.rc1716009070@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.507416c3115e@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.507416c3115e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1716009070
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix b/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix

For this and other tests, consider using `testers.testEqualContents` rather than doing positive and negative tests directly. Since that tester compares two directories with diffoscope, it covers:

1. mode bits
2. contents
3. filenames

in a thorough way.

Some of these tests are super simple and it's not needed per se. But I really like it as a way to make sure that a given hook does exactly what it's supposed to do.
