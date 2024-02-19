From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl timer failing Restic
Date: Mon, 19 Feb 2024 11:34:20 +0000
Message-ID: <289849.c1952261094@nixpkgs.nixlore.dev>
In-Reply-To: <289849@nixpkgs.nixlore.dev>
References: <289849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289849#issuecomment-1952261094
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the `timerConfig` is passed directly to systemd, the attrs have to be capitalized (unlike the majority of NixOS options). `timerConfig = { OnCalendar = "weekly"; Persistent = true; };` should work for you.
