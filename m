From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Mon, 12 Feb 2024 16:31:13 +0000
Message-ID: <286763.rc1486453413@nixpkgs.nixlore.dev>
In-Reply-To: <286763.patch.e0f4814f0e53@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.patch.e0f4814f0e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1486453413
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

On the second thought, masking `ptxas_version` unconditionally may in principle lead to cache-related regressions

1. We could do a more granular masking: https://gist.github.com/SomeoneSerge/eb76a1ca5bd99d7af02404933af38c6d
2. We could replace the whole cache_key function and make it return jaxlib's nix hash (I maybe like this, but I also didn't look very far)
