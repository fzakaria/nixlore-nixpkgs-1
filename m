From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 18:45:43 +0000
Message-ID: <383450.r2718306631@nixpkgs.nixlore.dev>
In-Reply-To: <383450@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#pullrequestreview-2718306631
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The order of the attributes is kinda not the usual way to have them in nixpkgs.
Usually it's pname, version, src, nativeBuildInputs, buildInputs, postFixup, meta 

I also think that you can replace the 2 lines:

```
    wrapProgram $out/bin/buildbox-run-bubblewrap --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
    ln -sf buildbox-run-bubblewrap $out/bin/buildbox-run
```

with one single line using `makeWrapper`.
