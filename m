From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Sun, 19 Oct 2025 18:08:49 +0000
Message-ID: <380823.c3419851156@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3419851156
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to this discussion, `ceph` is already experiencing another build failure in `staging-next` (https://hydra.nixos.org/build/310250393; see https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3416737603).

A possible fix would be to simply disable the memory leak test in the cryptography package, which was done in v42.0.3. However, since `ceph` uses cryptography `v40.0.1`, I'm not sure if it would handle the memory leak properly (cryptography has changed much of its code to use `rust-openssl` in more recent versions). 

Using a more recent version of `cryptography` would be the best option, as they are tested against more recent versions of OpenSSL, but it appears that without a fix for this PyO3 issue, that would be difficult to achieve.

EDIT: I've created https://github.com/NixOS/nixpkgs/pull/453581. According to an OpenSSL contributor (https://github.com/openssl/openssl/pull/28945#issue-3526273488), the memory leak reports seem to be false positives caused by the leak checkers.
