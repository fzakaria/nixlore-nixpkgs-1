From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 19:14:03 +0000
Message-ID: <286763.rc1480422582@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1480178321@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1480178321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480422582
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

I'd like that we add a test first. Let's add a passthru test with a comment that we're making it passthru in case the circular dependencies (with torch) are introduced again.

Then we merge your patch (maybe same PR, separate commit), then we open a separate PR to uncomment the `pythonImportsCheck`.

The test could use `writePython3ScriptBin` instead of `withPackages`

Wdyt?
