From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shdotenv: init at 0.14.0
Date: Sun, 13 Oct 2024 15:32:29 +0000
Message-ID: <348161.c2409022899@nixpkgs.nixlore.dev>
In-Reply-To: <348161@nixpkgs.nixlore.dev>
References: <348161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348161#issuecomment-2409022899
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package depends on awk at runtime. The shell provided by nixpkgs-review seems to include awk by default. I am not sure if I should have added it as dependency or not.

It also depends on `cat` from coreutils. While most systems will have both of these, it definitely is depending on them being present on PATH and _might_ behave differently in environments with different awks on PATH (especially on macOS or non-NixOS linuxes) depending on what awk features the script uses.

(This can also cause trouble if something's used in a service or other context where the PATH may differ, but I imagine that's not as likely with this tool...)

You may want to use [`makeWrapper`/`wrapProgram`](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) to make ensure our gawk and coreutils are both on PATH. (Here's a good complete example of its use: https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview-example).
