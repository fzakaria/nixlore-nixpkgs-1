From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: enable structuredAttrs, fix unpatched shebang
Date: Sat, 12 Dec 2026 00:13:09 +0000
Message-ID: <598073.c7639703487@nixpkgs.nixlore.dev>
In-Reply-To: <598073@nixpkgs.nixlore.dev>
References: <598073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598073#issuecomment-7639703487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212001309.-dNZsV9DO3K9DQtUxheZZKmwVcXLaBpsjwEPVE3pAPY@z>

With strictDeps already on, the bash shebang of `bin/ssh-copy-id` isn't patched, since `patchShebangs` only searches host inputs. Could you add `bashNonInteractive` to `buildInputs` in `common.nix`?
