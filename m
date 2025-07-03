From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 08:19:00 +0000
Message-ID: <406725.c3031333552@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3031333552
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add CVE-2025-6021 to `meta.knownVulnerabilities`
- successful connection to vpn
- rebase onto latest master

To test, one may add the following to **configuration.nix**
```
nixpkgs.config.permittedInsecurePackages = [
  "libxml2-2.14.3"
];
```

> Requesting security team review due to the pinned libxml2 with known vulnerabilities fixed in the default version.

fwiw - "pinned libxml2" change looks similar to these: [one](https://github.com/NixOS/nixpkgs/blame/a328e664b00c853197702757042f58cf99c2a3e2/pkgs/by-name/ci/ciscoPacketTracer7/package.nix#L53), [two](https://github.com/NixOS/nixpkgs/blame/a328e664b00c853197702757042f58cf99c2a3e2/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L93), [three](https://github.com/NixOS/nixpkgs/blame/a328e664b00c853197702757042f58cf99c2a3e2/pkgs/by-name/ci/ciscoPacketTracer8/package.nix#L44).
