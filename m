From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Tue, 25 Feb 2025 16:08:10 +0000
Message-ID: <381032.r2641655591@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#pullrequestreview-2641655591
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how I feel about this.

I fully understand the need for running installer binaries that assume a global library path within derivations but, besides that,  `/nix` really ought to not be writeable.

OTOH, `/nix` ought to not be writeable in the first place, so this should be fine to have in practice?

We certainly don't need to force it to be either way as buildFHSEnv is just a compat layer. It should implement the same policy that the underlying system says in the things it keeps the same.

I'd like a second opinion of someone familiar with buildFHSEnv though. e.g. cc @K900
