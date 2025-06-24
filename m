From: "AkinoKaede" <AkinoKaede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Tue, 24 Jun 2025 16:46:50 +0000
Message-ID: <419596.c3001186099@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3001186099
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have read the code of lima, specifically because Lima retrieves its own path through `os.Args[0]` and looks for the Guest Agent via a relative path. However, /etc/profiles/per-user/<username>/bin/limactl is just a symbolic link, and the Guest Agent has not been linked to the relative path. Currently, apart from modifying lima's code, it seems that the only solution is to link `share/lima` to the user's profiles.

https://github.com/lima-vm/lima/blob/71963330ba5233f010b9eeb0ed7c032fd0f49005/pkg/usrlocalsharelima/usrlocalsharelima.go#L71-L97
