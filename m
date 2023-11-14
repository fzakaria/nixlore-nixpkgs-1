From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: init at unstable-2023-11-04
Date: Tue, 14 Nov 2023 14:45:51 +0000
Message-ID: <265822.c1810364518@nixpkgs.nixlore.dev>
In-Reply-To: <265822@nixpkgs.nixlore.dev>
References: <265822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265822#issuecomment-1810364518
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
outputs = [ "out" "server" ];

postInstall = ''
  moveToOutput 'bin/sshx' "$out"
  moveToOutput 'bin/sshx-server' "$server"
'';
```
adding this should be enough

But i think to actually run the server building the frontend would also be required, but i think we can postpone that [until self hosting the server is actually supported](https://github.com/ekzhang/sshx/pull/45#issuecomment-1806824666).
