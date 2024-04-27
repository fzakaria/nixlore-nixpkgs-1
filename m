From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: fetching dependencies via `dart pub get` results in TLS error if run in sandbox
Date: Sat, 27 Apr 2024 04:00:07 +0000
Message-ID: <307017.c2080349225@nixpkgs.nixlore.dev>
In-Reply-To: <307017@nixpkgs.nixlore.dev>
References: <307017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307017#issuecomment-2080349225
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also point out that using `pub get` in a FOD is not trivial, and took months to get right in Nixpkgs.

Pub likes to create many temporary files and leaves timestamps everywhere. Git dependencies are also not stable.

If you must use it, I recommend taking a look at the Nixpkgs implementation before the switch to Nix in #263345.
