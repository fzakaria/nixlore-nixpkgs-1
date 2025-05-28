From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coeurl: support curl 8.13
Date: Wed, 28 May 2025 09:52:55 +0000
Message-ID: <411684.c2915704319@nixpkgs.nixlore.dev>
In-Reply-To: <411684@nixpkgs.nixlore.dev>
References: <411684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411684#issuecomment-2915704319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without it nheko is nonfunctional with https matrix instances (aka all of them)

The changed line disable support for the altsvc mechanism, meaning that connections do not get upgraded to HTTP/3 automatically (potentially HTTP/2 too?)

The bug comes from one of the following features being disabled in curl (not bothering to check which):

- altsvc support
- http/1 support (very unlikely)
- http/2 support (unlikely)
- http/3 support

with curl 8.13 this became an error, as previously the unsupported flags would just be ignored

The alternative can be found here: https://git.chir.rs/darkkirb/nixos-config/src/commit/3fee04c0c722eef5644f672555bb552b8a90e528/overlays/workarounds.nix

which just overrides the version of CURL used by nheko and coeurl to be the older one
