From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvNoCC: drop `extraBuildInputs` on Darwin
Date: Mon, 24 Mar 2025 12:09:31 +0000
Message-ID: <392695.c2747913446@nixpkgs.nixlore.dev>
In-Reply-To: <392695@nixpkgs.nixlore.dev>
References: <392695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392695#issuecomment-2747913446
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, this is a breaking change because something may depend on the presence of the SDK even without a compiler. I reviewers feel strongly about it, I can drop the backport. On the other hand, having the SDK in the dev shell creates a bad experience for users who expect `mkShellNoCC` not to mess with their native toolchains.
