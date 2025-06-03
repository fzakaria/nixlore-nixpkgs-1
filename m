From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Tue, 03 Jun 2025 09:12:58 +0000
Message-ID: <394068.c2934283309@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2934283309
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe every parent dir needs to be readable as well... not sure So if thats the case, maybe but your cert into some world readable dir and symlink it into your original location. (Esentially inverting your current symlink setup)

That was it! Well, I didn't completely invert the setup, but simply copied the cert-chain to `/etc/nix/MyCompanyRootCertificateCombined.pem`, and now when trying to build `mdbook` it correctly prints the whole certificate chain from the file.

Now gitbutler built successfully as well :)

Thanks for your continuous help! Should I post my use-case, i.e., symlink to a non-world-readable certificate, in an existing issue or somewhere else?
