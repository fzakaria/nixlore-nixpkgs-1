From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 19 Feb 2025 22:47:04 +0000
Message-ID: <383163.c2669933255@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2669933255
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi: `litebrowser` works fine without adding `utf8proc` as a dependency. Does that prove that `utf8proc` should not be a `propagatedBuildInput`?

I'd say it's fine to not include it to `propagatedBuildInput` until we have an evidence of at least one package needing it.



> @trofi Regarding the failure of collabora-online, as far as I can determine, that is actually a failure of libreoffice-collabora, which is currently broken on master. See:
> 
> ```shell
> nix build --system aarch64-linux github:NixOS/nixpkgs/master#libreoffice-collabora --print-build-logs
> nix build --system x86_64-linux github:NixOS/nixpkgs/master#libreoffice-collabora --print-build-logs
> ```
> 
> Is that something that should stop this getting merged?

I would say this should not be blocking this PR merge to `master`.
