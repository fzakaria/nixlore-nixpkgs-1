From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Wed, 14 May 2025 22:42:44 +0000
Message-ID: <396195.c2881757108@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://gitlab.gnome.org/GNOME/libxml2/-/issues/751, it might be the case that the ABI breakage is not relevant, so we could create a hack like:

```nix
(runCommand "libxml2-fake-old-abi" {} ''
  mkdir -p "$out/lib"
  ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
'')
```

Not sure if it that will work, might be worth a try.
