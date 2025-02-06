From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 05:43:25 +0000
Message-ID: <351158.c2638888047@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#issuecomment-2638888047
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that any sort of validation would be better than the current state.
As for complexity: this PR used to be a lot simpler, and then was made more rigorous after review input. It would be ironic if it was now too large to accept for that reason (but of course reviewers are not monolithic).

This version will additionally reject never-released versions like "23.12", and catch impossible versions like "24.22". Those are less problematic versions than "unstable", but could still happen from misunderstandings or typos.
It will also prevent you from setting a newer version than your nixpkgs version, though that seems fairly niche.

As a consequence of being a "generic NixOS version" option type, the description can't contain suggestions specific to `stateVersion`. An assertion is able to give more specific advice there.
