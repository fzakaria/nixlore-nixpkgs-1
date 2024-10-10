From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: order pool sync services before final.target
Date: Thu, 10 Oct 2024 18:56:39 +0000
Message-ID: <347329.c2405828239@nixpkgs.nixlore.dev>
In-Reply-To: <347329@nixpkgs.nixlore.dev>
References: <347329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347329#issuecomment-2405828239
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great suggestion.

I think it would be really helpful if one could link to some docs or some comment explaining this possible behavior of systemd a little bit further. Having such link in the PR (or IMO in the commit message) makes it much easier to later understand why that config was added (esp. in case that behavior of systemd needs to change in the future).

You mentioned another "NUT" service where this setting is already required. (I assume "NUT" stands for "Network UPS Tools".) Here in nixpkgs (at current master) I only found one service which also has `Before=final.target` set, which is `apcupsd`, did you mean that one?

https://github.com/NixOS/nixpkgs/blob/9a34180788642b599b442aad94a630ae07a72f8a/nixos/modules/services/monitoring/apcupsd.nix#L189

The explaining link there from the [OpenSUSE forum](http://forums.opensuse.org/english/get-technical-help-here/applications/479499-apcupsd-systemd-killpower-issues.html) sadly seems broken (& archive.org is down too at time of writing …). I assume this post was migrated to [this location](https://forums.opensuse.org/t/apcupsd-and-systemd-killpower-issues/83864), but that does also not explain why/if `final.target` is required.
The commit 95e2006653fed23045f651c6d35cee7ceb26c07e introducing that line is also missing further explanation.
