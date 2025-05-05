From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.virtualenv-clone: fix tests
Date: Mon, 05 May 2025 02:50:11 +0000
Message-ID: <404248.c2849781075@nixpkgs.nixlore.dev>
In-Reply-To: <404248@nixpkgs.nixlore.dev>
References: <404248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404248#issuecomment-2849781075
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` are failing:
```
 FAILED tests/test_fixup_scripts.py::TestFixupScripts::test_fixup_pth_file - PermissionError: [Errno 13] Permission denied: '/tmp/test_fixup_pth_file.pth'
```
You may want to add `writableTmpDirAsHome` into `nativeCheckInputs`
