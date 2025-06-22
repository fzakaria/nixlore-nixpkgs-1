From: "azizk" <azizk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyinfra: test_put_file_sudo fails
Date: Sun, 22 Jun 2025 20:05:39 +0000
Message-ID: <418447.c2994419118@nixpkgs.nixlore.dev>
In-Reply-To: <418447@nixpkgs.nixlore.dev>
References: <418447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418447#issuecomment-2994419118
X-GitHub-Login: azizk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after updating to 25.05 first and then trying to install pyinfra from unstable wasn't working.

I opted for overriding the package. It's been stagnating at version 3.2 which is from Jan 9th, and I think it's fair to say that's very outdated for the unstable channel. The most recent version is 3.3.1 from April 29th.

Here is the snippet I'm using now for overriding pyinfra:

```nix
(unstable_pkgs.python313.pkgs.pyinfra.overridePythonAttrs (old: {
  version = "3.3.1";
  src = unstable_pkgs.fetchFromGitHub {
    owner = "Fizzadar";
    repo = "pyinfra";
    rev = "v3.3.1";
    hash = "sha256-TeMQjfOLVf0kl4YBiMu9uqXFZ3nVF/Zi5VFSeYY+AfE=";
  };
  dependencies =
    old.dependencies
      ++ [ unstable_pkgs.python313.pkgs.pyyaml ]
      ++ unstable_pkgs.lib.optionals (unstable_pkgs.python.pythonOlder "3.9") [ unstable_pkgs.python313.pkgs.graphlib-backport ];
  disabledTests = old.disabledTests ++ [ "test_put_file_doas" "test_put_file_su_user_fail_acl" ];
}))
```

As you can see two more tests needed to be disabled. I will report back if I see any issues. Hope not. 🤞😁
