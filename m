From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: change dropPrivileges default to false
Date: Mon, 08 Jul 2024 07:26:35 +0000
Message-ID: <308703.c2213233996@nixpkgs.nixlore.dev>
In-Reply-To: <308703@nixpkgs.nixlore.dev>
References: <308703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308703#issuecomment-2213233996
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy to issue a warning if both `services.nomad.enableDocker = true` and `services.nomad.dropPrivileges = false`. I could go either way on an assertion.

I would prefer not to rely on `client.enableDocker` because it is also possible to set this option outside of NixOS via [`services.nomad.extraSettingsPaths`](https://search.nixos.org/options?channel=unstable&show=services.nomad.enableDocker&from=0&size=50&sort=relevance&type=packages&query=nomad), making any warnings potential false positives.
