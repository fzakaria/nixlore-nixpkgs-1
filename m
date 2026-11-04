From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Wed, 04 Nov 2026 11:30:03 +0000
Message-ID: <263295.c6629451144@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-6629451144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I disagree that it's an abuse

Here's my suggestion for a `stateVersion` policy:
- For changes in defaults only relevant to an opt-in feature (`foo.enable = true`), use a separate `foo.stateVersion`, like what [stalwart does](https://github.com/NixOS/nixpkgs/blob/ec6904f7924fd6ecd721824586ae5f988cccb8a7/nixos/modules/services/mail/stalwart.nix#L35) (though I think it should be 0, 1, ... instead of the release number), so that you only need to specify the option if you opted in, and can migrate that feature separately
- For changes in defaults to features enabled by default, use `system.stateVersion`, so as to not bloat the minimum configuration for new users
