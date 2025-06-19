From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: validate NixOS configuration path
Date: Thu, 19 Jun 2025 19:52:27 +0000
Message-ID: <418243.c2989036040@nixpkgs.nixlore.dev>
In-Reply-To: <418243@nixpkgs.nixlore.dev>
References: <418243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418243#issuecomment-2989036040
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tejing1 I changed my opinion about validating the NixOS path. It is probably the only idea that will cover all cases (in #417191, you could still corrupt your system if you passed `nixos-rebuild switch --flake path:/etc/nixos` for example).

I will only validate the 2 destructive cases though to not complicate too much the code, that is either the `switch` or `boot`. In the other cases you will probably still get a crypt error message (e.g., `boot-vm`), but at least your system will not be damaged.
