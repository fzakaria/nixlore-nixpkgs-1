From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sun, 22 Jun 2025 22:32:13 +0000
Message-ID: <418688.rc2160512083@nixpkgs.nixlore.dev>
In-Reply-To: <418688.rc2160361935@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.rc2160361935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2160512083
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    echo "Trying out: $cmd1"
> +    ${python.interpreter} -c 'import ROOT; '"$cmd1"
> +
> +    # Make sure we can also load libraries via the interpreter, for example
> +    # libCore from ROOT itself. Successful load returns status code zero.
> +    cmd2='assert(ROOT.gInterpreter.Load("libCore") == 0)'
> +    echo "Trying out: $cmd2"
> +    ${python.interpreter} -c 'import ROOT; '"$cmd2"

You're right. I have implemented them following a request by @ShamrockLee.

But I checked again: using ROOT to lookup C++ namespaces auto-loads the ROOT libraries like `libCore.so`, and I can also check if the standard library is available by doing `import ROOT.std`. So indeed, these tests were redundant and I have removed them again. Hope that's okay, @ShamrockLee!
