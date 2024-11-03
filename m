From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Sun, 03 Nov 2024 02:43:23 +0000
Message-ID: <340162.c2453270012@nixpkgs.nixlore.dev>
In-Reply-To: <340162@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#issuecomment-2453270012
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change started leaking the current python interpreter into every build that consumes it. That broke the python version detection in e.g. the `openvino` build for `python311Packages.openvino`, which now builds a wheel for the wrong Python version.
