From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: Capture stdout in failure logs
Date: Thu, 13 Mar 2025 11:25:55 +0000
Message-ID: <389336.c2720918967@nixpkgs.nixlore.dev>
In-Reply-To: <389336@nixpkgs.nixlore.dev>
References: <389336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389336#issuecomment-2720918967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Piping stderr into stdout would break the `commit` feature, where update scripts are expected to output JSON to stdout.

I would suggest redirecting stdout to stderr in the update script if the script is abusing stdout, rather than doing that in `update.nix`.
