From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Mon, 01 Apr 2024 09:43:51 +0000
Message-ID: <293826.c2029493691@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-2029493691
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out how to run the server (it was pretty obvious), and it looks like it's trying search the wrong place for the providers.
After clearing `~/.config/daytona` (it was needed) and running the non-wrapped server, it downloaded the provider into `~/.config/daytona/providers/docker-provider/docker-provider`, so the `$out/share/daytona/providers` directory probably has to have the same nesting.
I can't really look into it more right now, but I think it's worth looking into.

I am not sure, which is better:
- prefetch the binaries into the nix-store
- let the program handle the fetching of the binaries

both work, because the binaries seem to be statically linked
