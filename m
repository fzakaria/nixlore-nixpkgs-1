From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helmPlugins.helm-secrets: depends on non-free vault package
Date: Sat, 18 May 2024 06:09:48 +0000
Message-ID: <309976.c2118657926@nixpkgs.nixlore.dev>
In-Reply-To: <309976@nixpkgs.nixlore.dev>
References: <309976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309976#issuecomment-2118657926
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about switching the dependency from vault to OpenBAO - would that be possible?

Heh, I didn't realize LF forked Vault too. :popcorn:

It's certainly possible, but might have unintended side effects for Nix users. (I realize how annoying that might sound, given your recent experience.)

By default, helm-secrets supports [vals](https://github.com/helmfile/vals) and [sops](https://github.com/getsops/sops). After a quick glance, it looks like both sops and vals use the Vault Go library, so maybe we don't even need `vault` at runtime anyway...

I wonder if sops and vals will have to alter their licenses...

**Edit:**
It seems the [Go client library](https://github.com/hashicorp/vault-client-go) is still [MPL-2.0](https://github.com/hashicorp/vault-client-go/blob/main/LICENSE).
