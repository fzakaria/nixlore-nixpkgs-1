From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 10:41:18 +0000
Message-ID: <425191.c3073106288@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3073106288
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be clear the "complication" in overriding is `enabledTestPaths = prev.enabledTestPaths or [] ++ [ my stuff ]` instead of `enabledTestPaths = prev.enabledTestPaths ++ [ my stuff ]`, correct?

It would be

`enabledTestPaths = (if prev.enabledTestPaths or null == null then [ "." ] else prev.enabledTestPaths) ++ [ "my stuff" ]`

without this change.
