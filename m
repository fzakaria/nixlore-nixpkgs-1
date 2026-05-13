From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Wed, 13 May 2026 04:31:58 +0000
Message-ID: <370444.c4437289228@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4437289228
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Lassulus and @oddlama! Thank you for the great work on `vars` and exploring how we can make secret management more declarative. I've been following this PR closely.

I wanted to share a complementary effort I've been working on called [`nixos-artifacts`](https://github.com/Mutasem-mk4/nixos-artifacts) (currently proposed in [PR #519619](https://github.com/NixOS/nixpkgs/pull/519619) and [RFC #201](https://github.com/NixOS/rfcs/pull/201)). 

While `vars` proposes a broad framework for both public and secret "facts" with generators, `nixos-artifacts` takes a narrower, highly opinionated approach focused specifically on the secret provisioning lifecycle. It provides a simple translation layer allowing service modules to declare secrets abstractly while operators choose a backend (`sops-nix`, `agenix`, `systemd-creds`, or `dummy`).

I believe our efforts are highly aligned. `vars` could potentially use `nixos-artifacts` as its secure provisioning backend, or `nixos-artifacts` could adopt `vars` generators natively in the future. 

I'd love to help test `vars` or discuss how we might merge our abstractions to give NixOS users the best possible experience without fragmenting the ecosystem. Let me know what you think!
