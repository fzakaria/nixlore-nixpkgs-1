From: "e-nikolov" <e-nikolov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clamav-freshclam.service
Date: Sun, 21 Jan 2024 06:31:08 +0000
Message-ID: <282450.c1902529913@nixpkgs.nixlore.dev>
In-Reply-To: <282450@nixpkgs.nixlore.dev>
References: <282450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282450#issuecomment-1902529913
X-GitHub-Login: e-nikolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the relevant PR: https://github.com/NixOS/nixpkgs/pull/258680

> `multi-user.target` no longer depends on `network-online.target`.
  This will potentially break services that assumed this was the case in the past.
  This was changed for consistency with other distributions as well as improved boot times.
> We have added a warning for services that are
  `after = [ "network-online.target" ]` but do not depend on it (e.g. using `wants`).
