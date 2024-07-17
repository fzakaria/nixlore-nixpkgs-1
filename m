From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: avoid top level `with lib`; use `lib` before `builtins`
Date: Wed, 17 Jul 2024 17:35:28 +0000
Message-ID: <327757.r2183580409@nixpkgs.nixlore.dev>
In-Reply-To: <327757@nixpkgs.nixlore.dev>
References: <327757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327757#pullrequestreview-2183580409
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As discussed, we may want to reduce amount of boilerplate a bit, and either have smaller local `let` blocks where they're needed or (*gasp*) use `with lib;` for small scopes.

@philiptaron I'm sure you inspected this file and found that it's not worth doing that right here right now. If there is potential though, you could add a `# XXX: ...` comment to the big block so the next person can pick it up. Otherwise, let's make it more readable for all those beginners reading NixOS code for the first time.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
