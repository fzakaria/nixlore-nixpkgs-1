From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: Prevent lock file creation in with-extensions directory
Date: Tue, 17 Jun 2025 18:41:51 +0000
Message-ID: <415412.c2981459934@nixpkgs.nixlore.dev>
In-Reply-To: <415412@nixpkgs.nixlore.dev>
References: <415412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415412#issuecomment-2981459934
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mind sharing why this is needed - as in why other extensions didn't have problem without this?

I haven't looked into it much further other than to confirm that the issue isn't solvable on the extension side (as the data archive API does not expose an option to force a read-only-no-lock open).

As for why other extensions don't have that problem, I can only assume that none of the extensions that have been packaged so far try to generate a data archive as part of their build process and ship it in their installation directory.
