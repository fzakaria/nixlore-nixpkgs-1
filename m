From: "zehauser" <zehauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: customize data directory
Date: Tue, 21 Jan 2025 07:52:23 +0000
Message-ID: <350617.c2603886412@nixpkgs.nixlore.dev>
In-Reply-To: <350617@nixpkgs.nixlore.dev>
References: <350617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350617#issuecomment-2603886412
X-GitHub-Login: zehauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did indeed set the option. 🙂 This change caused `calibre-web` to crash-loop with a confusing error.

Do we not normally try to avoid needlessly breaking changes in NixOS modules? I'm not super familiar with NixOS community standards yet, though I have been using NixOS for a year or two now and regularly updating (I'm on `nixos-unstable`) and have not seen any other cases like this yet. I have seen options get deprecated or renamed with a clear eval-time warning or error message. 

This breakage wasn't an edge case — we just changed the meaning of the option unconditionally, so that anyone who set it would be broken (at runtime). Wouldn't it have been better to deprecate and create a new option? Or even to try to do something clever like try to recognize an absolute path (the new semantics) vs a relative path (the old semantics)?

I'm not trying to criticize anybody here — I'd genuinely like to learn.
