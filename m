From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Sat, 13 Jul 2024 21:38:49 +0000
Message-ID: <326083.c2227109662@nixpkgs.nixlore.dev>
In-Reply-To: <326083@nixpkgs.nixlore.dev>
References: <326083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326083#issuecomment-2227109662
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll try to update the package here asap, which shouldn't take too long
since a new release is currently "in the works" on upstream's side.

In the meantime, since the compatibility issue only seems to be within the
tests, you can keep using the current stable version, simply skipping the
test phase with something like:
`(pkgs.visidata.overridePythonAttrs (_: { doCheck = false; }))`.

You can also override the `src` attribute the same way as above to override
the source to use the develop branch if desired.
