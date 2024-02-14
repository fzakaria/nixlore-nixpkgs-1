From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Wed, 14 Feb 2024 19:06:45 +0000
Message-ID: <287629.c1944428796@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1944428796
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i found the problem.
Its the following lines:
```
# Check dependent programs are installed
# Assume "which" is installed!
PROGS="ls awk grep cat mount xargs file ldd strings"
for PROG in $PROGS; do
	/nix/store/czis9iqs3ph8rxkndks4lf2qgh752yf4-which-2.21/bin/which $PROG 2>&1 > /dev/null
	if [ ! $? = "0" ]; then
		echo "ERROR: Dependend program '$PROG' is mising.  Can't run.  Sorry!"
		exit 1
	fi
done
```

resholve hardcodes all called Programa to their location in the store, without modifying `PATH`.
The Problem in the above snippet is, that the script is calling `which`, but not the programs in `PROGS`.
The reason @D3vil0p3r had no Problems here, is that all the programs were already in his `PATH`.

When I remove the above snippet, the script works correctly for me, as when actually running the binaries from `PROGS`, they were already hardcoded by resholve.

Conclusion: Patch the above code snippet out, as it isn't necessary here.
