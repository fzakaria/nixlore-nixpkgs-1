From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Sat, 04 Oct 2025 15:49:31 +0000
Message-ID: <310373.c3368370887@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-3368370887
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about circumventing the FOD hash issue like this?
```nix
let
  originalVersion = "1.0.0";
in
stdenv.mkDerivation (finalAttrs: {
  version = originalVersion;
  src = fetchFromGitHub {
    tag = "v${finalAttrs.version}";
    hash = if finalAttrs.version == originalVersion then
      "sha256-..."
    else
      "";
  };
})
```
