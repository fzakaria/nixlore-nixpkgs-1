From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cplex: consider requireFile
Date: Sat, 28 Jun 2025 16:57:21 +0000
Message-ID: <420480.c3015761869@nixpkgs.nixlore.dev>
In-Reply-To: <420480@nixpkgs.nixlore.dev>
References: <420480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420480#issuecomment-3015761869
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for report.
https://github.com/NixOS/nixpkgs/blob/30e2e2857ba47844aa71991daa6ed1fc678bcbb7/pkgs/applications/science/math/cplex/default.nix#L26-L28
We should only use `requireFile` when the file is distribution-restricted, has no public download link, and is always the same, since we need to define its `outputHash`.
