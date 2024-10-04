From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-wrapper: remove package and NixOS modules
Date: Fri, 04 Oct 2024 14:18:55 +0000
Message-ID: <341838.c2393826619@nixpkgs.nixlore.dev>
In-Reply-To: <341838@nixpkgs.nixlore.dev>
References: <341838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341838#issuecomment-2393826619
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know if opening a new issue would be more appropriate, but as this PR is just 3 weeks old:

This PR breaks *building the driver of* `nixosTests.dnsdist.dnscrypt` because it removes the file `nixos/tests/dnscrypt-wrapper/secret.key`, which is still referrenced by: https://github.com/NixOS/nixpkgs/blob/6f26c88376a17aaaa37d16d360c974b9fe0049c5/nixos/tests/dnsdist.nix#L67

I discovered this by accident and have no experience with dnscrypt-wrapper & co., so without further research I cannot decide whether the key setting is no longer required or if the secret file is still required for the test.
