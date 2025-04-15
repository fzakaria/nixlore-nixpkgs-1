From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: 0.7.0 -> 0.8.0
Date: Tue, 15 Apr 2025 16:33:13 +0000
Message-ID: <394097.c2806779475@nixpkgs.nixlore.dev>
In-Reply-To: <394097@nixpkgs.nixlore.dev>
References: <394097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394097#issuecomment-2806779475
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.

That might be a legitimate bug. The Linux kernel keyring gave me `ENOKEY` but some people report it returning `ENOENT` (the error you are seeing).

So `s/ENOKEY/ENOENT/` in https://github.com/Foxboron/ssh-tpm-agent/blob/master/internal/keyring/keyring_test.go and https://github.com/Foxboron/ssh-tpm-agent/blob/master/internal/keyring/threadkeyring_test.go should resolve it. 

But I should probably figure out why the tests are not failing with the correct error on my end. While it *seems* like others get the "correct" `ENOENT`.

This could be me misunderstanding the API as well.
