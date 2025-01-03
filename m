From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 05:42:13 +0000
Message-ID: <369304.c2568718407@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2568718407
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need temporary variables.

Try this:
```nix
{
  postUnpack = ''
    a=''${src//.tar.gz/} # Trim the file extension.
    b=''${a#-*} # Trim the extra version information
    cd ''${b#*-} # Trim the /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeee-
  '';
}
```
