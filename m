From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: configurable package and extraPackages
Date: Mon, 25 Dec 2023 20:54:14 +0000
Message-ID: <276525.c1869114895@nixpkgs.nixlore.dev>
In-Reply-To: <276525@nixpkgs.nixlore.dev>
References: <276525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276525#issuecomment-1869114895
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm actually having trouble running the service at all (even without this patch). I put the example from the docs in my configuration.nix, but when I try to log in, it says that the password is invalid. Here's the configuration I'm using:

```nix
  services.livebook = {
    enableUserService = true;
    port = 20123;
    # See note below about security
    environmentFile = pkgs.writeText "livebook.env" ''
      LIVEBOOK_PASSWORD = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx";
    '';
  };
```

Any idea what could be going wrong?
