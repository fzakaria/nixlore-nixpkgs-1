From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` fails for paths located in `/nix/store` on sandboxed Darwin
Date: Sun, 13 Oct 2024 02:09:53 +0000
Message-ID: <343576.c2408786836@nixpkgs.nixlore.dev>
In-Reply-To: <343576@nixpkgs.nixlore.dev>
References: <343576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343576#issuecomment-2408786836
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked at the Linux sandbox code but AFAICT the Darwin sandbox profile only allows RW access to child directories of dependencies under `/nix/store`.`/nix/store` itself only gets read access: https://gist.github.com/al3xtjames/7a01839dee4f369bebdc9542772b532b#file-sandbox-log-L183
