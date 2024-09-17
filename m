From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Tue, 17 Sep 2024 15:56:24 +0000
Message-ID: <325674.c2356329387@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2356329387
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm only proposing that the maintainers of a small set of modules make a decision for a stateless appliance VM, and I can help with that.

I still don't get why it's preferable for the people who **aren't** maintaining the appliance, to make those decisions.

So far, my experience is that it's caused a multi-month hold-up on a security-related change, and a need to discuss the specifics of the appliance in an otherwise-unrelated PR.

Could you say why neither alternative solution I proposed are workable for you? *i.e.*
- pinning `stateVersion` in the appliance and whoever maintains it can deal with version bumps in their own time, or
- setting `stateVersion = with lib; versions.majorMinor version;` and dealing with changes as they come but without blocking module maintenance.
