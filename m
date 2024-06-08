From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: respect boot java runtime settings
Date: Sat, 08 Jun 2024 13:26:09 +0000
Message-ID: <306712.c2156036855@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712#issuecomment-2156036855
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patching the upstream launcher script seems rather brittle. Would you be able to achieve the desired result by overriding the `jdk` argument, like: `jetbrains.mps.override { jdk = some-other-jdk; }`? Or alternatively, setting `MPS_JDK` to an empty string?

Overriding `jdk` requires an additional installation. It is actually nix's launcher receiving the patches, avoid setting `MPS_JDK` if `*.jdk` exists, achieving the same effect of setting it to empty. This script has to be patched; please compare the difference in the description.
