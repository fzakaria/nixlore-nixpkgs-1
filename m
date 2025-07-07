From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Mon, 07 Jul 2025 14:31:11 +0000
Message-ID: <409848.c3045434921@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3045434921
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I may have got it.
I think the issue is that your nix-daemon does not inherit the impure `NIX_SSL_CERT_FILE` env var from your user, which is pretty common on linux.

To make FODs correctly inherit the impure env var, add this to your `/etc/nix/nix.conf`
```
experimental-features = some-other-feature1 some-other-feature2 configurable-impure-env
impure-env = NIX_SSL_CERT_FILE=/absolute/path/to/your/cert/bundle
```

If you're using NixOS you can configure `nix.settings` in your nixos configuration:
```nix
nix.settings = {
  experimental-features = [
    "some-other-feature1"
    "some-other-feature2"
    "configurable-impure-env"
  ];
  impure-env = [ "NIX_SSL_CERT_FILE=/absolute/path/to/your/cert/bundle" ];
};
```

Very, very hacky.

There are currently discussions in some Nix and Lix development channels about making this automatically work.
