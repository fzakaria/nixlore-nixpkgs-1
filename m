From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: landrun (aarch64-linux)
Date: Sat, 21 Jun 2025 08:27:38 +0000
Message-ID: <418645.c2993459716@nixpkgs.nixlore.dev>
In-Reply-To: <418645@nixpkgs.nixlore.dev>
References: <418645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418645#issuecomment-2993459716
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nvm, I didn't notice that on `x86_64` the `ld-linux` shared object is in `${pkgs.glibc}/lib` and that points to `${pkgs.glibc}/lib64/<lib>`. But on `aarch64`, everything is in `${pkg}/lib64` due to 32-bit compatibility being optional on armv8.
