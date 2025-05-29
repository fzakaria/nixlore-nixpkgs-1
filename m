From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Thu, 29 May 2025 18:42:44 +0000
Message-ID: <299542.c2920264685@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-2920264685
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I would like to override just a package passed via _module.args it would look like:

```nix
passthru = {
  tests = {
    nixos = nixosTests.discourse.extendNixOS {
      module = { };
      specialArgs.package = pkgs.discourse;
    };
  };
};
```  
as module argument is required. Correct?
