From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Thu, 28 Nov 2024 07:54:25 +0000
Message-ID: <359641.c2505465864@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2505465864
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the use of environment variables to control the Go compiler, the current implementation of this PR shadows `env.GO111MODULES`, `env.GOTOOLCHAIN`, `env.GOOS`, and `env.GOARCH`, as the previous `buildGoModule` implementation did to the directly-specified version of these arguments.

Should we respect users' specifications for all these variables via `env` or keep shadowing them silently?
