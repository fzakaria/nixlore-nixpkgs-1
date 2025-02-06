From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 23:40:58 +0000
Message-ID: <379754.r2600263541@nixpkgs.nixlore.dev>
In-Reply-To: <379754@nixpkgs.nixlore.dev>
References: <379754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379754#pullrequestreview-2600263541
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was originally a bit more in favor of changing the option type instead of, or in addition to, using an assertion. But on reflection this is a special case where we want to grab the attention of anyone who makes a likely-to-be-uninformed change to this option. An option-specific error message makes more sense as an assertion, and we don't want an option type that is more specific than `str` but less specific than the assertion because we want to always catch the user with the more helpful assertion message as soon as they do anything wonky, and not nudge them into something that looks right but isn't what they want via a more generic type error. So this looks good to me (and if we want to do more complicated version checking later, we should do it within this assertion and not elsewhere).

Reviewed-by: rhendric <rhendric@users.noreply.github.com>
