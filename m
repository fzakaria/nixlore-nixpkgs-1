From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Sat, 05 Jul 2025 21:46:16 +0000
Message-ID: <398370.c3040306209@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-3040306209
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse if you are able to reproduce, please run with https://github.com/NixOS/nixpkgs/pull/422798 applied. I believe this situation is either triggered by a user having some other instance of `switch-to-configuration` running that has for some reason not yet finished (and thus still has the lock obtained), or there is a bug in switch-to-configuration itself in which the program attempts to perform the system switch twice (as opposed to the user switches performed as child processes of the main invocation of switch-to-configuration, see https://github.com/nixos/nixpkgs/blob/a292fd0eb0e40892adea0a08b9bb7ed3835c296b/#L1955 for more details). I'm having a hard time to try and reproduce the latter, so I'm leaning on the former.
