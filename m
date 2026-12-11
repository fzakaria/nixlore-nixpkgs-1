From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: cannot enable the dump service without its timer
Date: Fri, 11 Dec 2026 19:38:16 +0000
Message-ID: <598118.c7632373452@nixpkgs.nixlore.dev>
In-Reply-To: <598118@nixpkgs.nixlore.dev>
References: <598118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598118#issuecomment-7632373452
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the service seems to just execute `forgejo dump` under the hood I think it would be better for your use case to just execute the command yourself, especially since restic can read the resulting file directly from stdin without saving it to disk first with `--stdin-from-command`.
