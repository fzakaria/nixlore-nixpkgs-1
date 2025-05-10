From: "sybereal" <sybereal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Sat, 10 May 2025 12:44:07 +0000
Message-ID: <385366.c2868830155@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2868830155
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurred on my work laptop, which I don't have access to right now, but it worked without changing the sandbox settings on another machine. The key difference between the two is that the machine that errored is a single-user Nix install in WSL2, from before systemd was available. On the machine that works, it's also WSL2, but a regular multi-user install, since it was configured after systemd support was released.

On the machine where it works:

- Which Nix variant are you using? Vanilla Nix, via `sh <(curl -L https://nixos.org/nix/install) --daemon`
- What is your `ssl-cert-path` if you run `nix config show`? There is no `ssl-cert-path`, only `ssl-cert-file`, which is set to `/etc/ssl/ca-bundle.pem`.
- Is `$NIX_SSL_CERT_FILE` set in your normal shell environment? Yes, to `/etc/ssl/ca-bundle.pem`.
- What is the `$NIX_SSL_CERT_FILE` set in FOD-based fetchers? `/nix/store/2wmmwdbxp6myhdbrqsan7nbpsfazszvl-nss-cacert-3.108/etc/ssl/certs/ca-bundle.crt`

I will edit this comment once I am on my work machine again and check there.

Update for the machine where it doesn't work:

- Which Nix variant are you using? Vanilla Nix in single-user configuration, via `sh <(curl -L https://nixos.org/nix/install) --no-daemon`
- What is your `ssl-cert-path` if you run `nix config show`? There is no `ssl-cert-path`, only `ssl-cert-file`, which is set to `/etc/ssl/ca-bundle.pem`.
- Is `$NIX_SSL_CERT_FILE` set in your normal shell environment? Yes, to `/etc/ssl/ca-bundle.pem`.
- What is the `$NIX_SSL_CERT_FILE` set in FOD-based fetchers? `/etc/ssl/ca-bundle.pem`
