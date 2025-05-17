From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sat, 17 May 2025 19:05:35 +0000
Message-ID: <361155.c2888541475@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2888541475
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwillikers poking around at this a bit this afternoon.

The unrar2-cffi package basically builds its own wheel and then installs the wheel it whatever environment it is in before it runs it's test suite.

in the build() and test() functions here: https://github.com/noaione/unrar2-cffi/blob/develop/build.sh#L20-L33

Then it just calls pytest and runs the tests in https://github.com/noaione/unrar2-cffi/tree/develop/tests which are what are failing here.

I've tried a couple things to emulate that locally but I have not had any luck. I do get different errors, which is always a good sign, but no successes yet.

Is there a proper nix way to setup a venv in the `/build/<pname>-<version>` folder where the build happens and then just install the package there? I think that will make the tests happy.
