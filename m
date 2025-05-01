From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 17:37:17 +0000
Message-ID: <403269.c2845332034@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2845332034
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://stackoverflow.com/a/44354466 and https://bugzilla.mindrot.org/show_bug.cgi?id=1424. From what I understand, the OpenSSH server supports signals via messages, but the client does not. So it looks like the only way to avoid a PTY and still have signals available would be to use an ssh library instead of the regular `ssh` command. This would of course add a dependency and additional complexity.
