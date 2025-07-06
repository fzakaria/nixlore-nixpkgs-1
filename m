From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Sun, 06 Jul 2025 19:31:52 +0000
Message-ID: <420978.c3042356899@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#issuecomment-3042356899
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want it in the bash code as a "last line of defense", so that whatever nix language machinery (if any, just leaving it to the bash code is also an option) we put in place to try to make this behave nicely isn't also bearing the security load. The nix code changes a lot more often than the builder script, and its logic has more than just security in mind. A check in the builder script is easier to be sure does the security side of the job correctly, and is much more likely to keep doing its job correctly long term, as well as reveal bugs in the nix code that would otherwise silently reintroduce this security hole.
