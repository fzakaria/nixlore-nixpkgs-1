From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passdetective: init at 1.0.7
Date: Sun, 14 Jan 2024 10:05:37 +0000
Message-ID: <280760.c1890905804@nixpkgs.nixlore.dev>
In-Reply-To: <280760@nixpkgs.nixlore.dev>
References: <280760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280760#issuecomment-1890905804
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kinda icky that the binary is not lowercase but hey, that's what upstream provides.

We could adjust it. For `go365` I'm doining this:

```bash
  postInstall = lib.optionalString (!stdenv.isDarwin) ''
    mv $out/bin/Go365 $out/bin/$pname
  '';
```
