From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darwin.Libsystem
Date: Thu, 21 Mar 2024 16:44:40 +0000
Message-ID: <288746.c2012959320@nixpkgs.nixlore.dev>
In-Reply-To: <288746@nixpkgs.nixlore.dev>
References: <288746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288746#issuecomment-2012959320
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the failing line: https://github.com/NixOS/nixpkgs/blob/a5f6f1555f5ce57962b7573c6da58e025e18e514/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix#L21

Which fails because this line is executed before: https://github.com/NixOS/nixpkgs/blob/a5f6f1555f5ce57962b7573c6da58e025e18e514/pkgs/build-support/fetchzip/default.nix#L54 (moving the downloaded file from `$downloadedFile` to `$renamed`).
