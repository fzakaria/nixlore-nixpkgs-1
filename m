From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: Install manpage
Date: Thu, 12 Jun 2025 15:03:39 +0000
Message-ID: <416147.r2921600245@nixpkgs.nixlore.dev>
In-Reply-To: <416147@nixpkgs.nixlore.dev>
References: <416147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416147#pullrequestreview-2921600245
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your PR, I didn't notice the manpage missing.
I dislike this approach. This should be (and is) possible by setting `sphinxBuilders` to include `"man"`, see the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#using-sphinxhook).
For some reason sphinx then generates a `_static` folder which contains some JS, but we can delete that before the `installManPage` from the `sphinxHook` fails in `preInstallSphinx`.
